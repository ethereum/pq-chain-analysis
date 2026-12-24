---
id: gooloos-bbecb574-fixed-signer
format: 2
title: Gooloos free whitelist mint stops if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbbecb5740005cc7b55309122810b73cea08d3026'
  name: Gooloos
  code: verified
  code_url: https://etherscan.io/address/0xbbecb5740005cc7b55309122810b73cea08d3026#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf248feeddc8c27387155ed6c3026b5062fdf4963'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the whitelist signer's account free of real code; the key is fixed, so only a new deployment can replace
  it.
evidence_level: source
checks:
- id: fixed
  source: '0xbbecb5740005cc7b55309122810b73cea08d3026'
  file: contracts/Gooloos ETH.sol
  line: 18
  has: address private constant _SIGNER_PUBLIC_KEY = 0x5714410d6D3ECE9b78CEF0E70b8aE92b379b8136;
  says: the whitelist signer is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: check
  source: '0xbbecb5740005cc7b55309122810b73cea08d3026'
  file: contracts/Gooloos ETH.sol
  line: 39
  has: require(_recoverAddress(msg.sender, amount, signature) == _SIGNER_PUBLIC_KEY, "account is not whitelisted");
  says: whitelistMint requires the recovered address to be the constant signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xbbecb5740005cc7b55309122810b73cea08d3026'
  file: contracts/Gooloos ETH.sol
  line: 97
  has: return ECDSA.recover(_hash(account, amount), signature);
  says: the signature is recovered with ECDSA only
  for:
  - justification
  - what
- id: free
  source: '0xbbecb5740005cc7b55309122810b73cea08d3026'
  file: contracts/Gooloos ETH.sol
  line: 16
  has: uint public constant WHITELIST_UNIT_PRICE = 0.00 ether;
  says: the whitelist mint is free
  for:
  - what
- id: paid
  source: '0xbbecb5740005cc7b55309122810b73cea08d3026'
  file: contracts/Gooloos ETH.sol
  lines:
  - 27
  - 30
  has: require(msg.value == amount * NORMAL_UNIT_PRICE, "invalid mint price");
  says: mint sells at the normal price with no signature
  for:
  - what
- id: supply
  call: '0xbbecb5740005cc7b55309122810b73cea08d3026'
  fn: totalSupply()(uint256)
  is: '60'
  says: 60 tokens are minted at the block, below the 9,900 cap
  for:
  - what
- id: nocode
  code: '0x5714410d6d3ece9b78cef0e70b8ae92b379b8136'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x5714410d6d3ece9b78cef0e70b8ae92b379b8136'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - notes
- id: cap
  call: '0xbbecb5740005cc7b55309122810b73cea08d3026'
  fn: MAX_SUPPLY()(uint256)
  is: '9900'
  says: the supply cap is 9,900
  for:
  - what
- id: who-sends
  source: '0xbbecb5740005cc7b55309122810b73cea08d3026'
  file: 'contracts/Gooloos ETH.sol'
  line: 39
  has: 'require(_recoverAddress(msg.sender, amount, signature) == _SIGNER_PUBLIC_KEY, "account is not whitelisted");'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-bbecb574, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gooloos (verified): the free whitelist mint accepts only signatures from a constant signer via
    OpenZeppelin ECDSA, no ERC-1271 path. Migration notice (PQ-17), re-rated from MEDIUM to INFORMATIONAL; the paid
    mint needs no signature and stays open; 60 of 9,900 minted, holds 0 ETH. whose empty. Refuter agreed; no corrections.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Every claim settled: whitelistMint recovers ECDSA only against constant _SIGNER_PUBLIC_KEY (line 18, no setter, not a proxy); node shows signer codeless, nonce 0, 60/9900 minted \u2014 PQ-17 fits."
  claims: "99679c1167871106a5af1218bf98ca1daf051a31cc839c26083711b60634cc93"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "09ef3e46d2838fd6df95f3b1f272bda4392fafaac5cda6f6a610dad5ee28638f"
related: []
---

## What happens

Gooloos mints an NFT for free to a caller who shows a whitelist signature from one key fixed in its code. If that key's account takes real code, the free mint refuses every caller. The paid mint needs no signature, and 60 of 9,900 tokens are minted. Minters can't make the key vouch.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xbbecb5740005cc7b55309122810b73cea08d3026#code) requires the recovered signer to equal a constant key; no function replaces it.

## Reviewer notes

### Mechanism

whitelistMint (lines 38-50) recovers an EIP-712 signature over (caller, amount) with OpenZeppelin ECDSA.recover, which calls ecrecover with all gas (ECDSA.sol line 169), and requires the result to equal _SIGNER_PUBLIC_KEY, a constant (line 18). The price is WHITELIST_UNIT_PRICE, 0 ether (line 16), once per caller. There is no setter, no ERC-1271 or code-size branch, and the contract is not a proxy. The signer has no code and nonce 0 at the block. mint() (lines 27-36) sells at 0.03 ether with no signature, so buying stays open; only the free whitelist path would close. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the signer: the contract source has none (lines 38-50, 96-98).
- Ruled out: a setter or upgrade for the key: the key is a constant (line 18) and the contract is not a proxy.
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin, which forwards all gas (ECDSA.sol line 169).
- Ruled out: a closed path: totalSupply is 60 of 9,900 and whitelistMint has no pause or window, so the path is open at the block.
- Ruled out: funds at stake: the contract holds 0 ETH; withdrawAll sends to the owner with a 2,300-gas send, a separate concern for the owner's account, not this signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
