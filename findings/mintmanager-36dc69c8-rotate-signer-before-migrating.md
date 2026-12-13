---
id: mintmanager-36dc69c8-rotate-signer-before-migrating
format: 2
title: Token sale stops if its signer's account takes real code before rotating
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36dc69c8256d11d32fbc9218f332b95c61520f66'
  name: MintManager
  code: verified
  code_url: https://etherscan.io/address/0x36dc69c8256d11d32fbc9218f332b95c61520f66#code
  copies: 2
  family: fbe1154ad7ea4c5c44542c340d7b3be8
  upgradeable: 'no'
  admin: '0x33e0d839637986b80dc8ececca29e79ed598f92f'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setAuthorizedSigner before the current signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x36dc69c8256d11d32fbc9218f332b95c61520f66'
  file: MintManager.sol
  line: 133
  has: address recovered = ecrecover(hash, v, r, s);
  says: the purchase approval is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x36dc69c8256d11d32fbc9218f332b95c61520f66'
  file: MintManager.sol
  line: 174
  has: require(recovered == authorizedSigner, "INVALID_SIGNATURE");
  says: mintWithTweet requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: match2
  source: '0x36dc69c8256d11d32fbc9218f332b95c61520f66'
  file: MintManager.sol
  line: 216
  has: require(recovered == authorizedSigner, "INVALID_SIGNATURE");
  says: mintFallback requires the recovered address to equal the stored signer
  for:
  - evidence-1
- id: send
  source: '0x36dc69c8256d11d32fbc9218f332b95c61520f66'
  file: MintManager.sol
  lines:
  - 183
  - 184
  has: _sendTokens(user, tokenAmount);
  says: after the check the mint sends the buyer its tokens
  for:
  - what
- id: setter
  source: '0x36dc69c8256d11d32fbc9218f332b95c61520f66'
  file: MintManager.sol
  lines:
  - 93
  - 97
  has: function setAuthorizedSigner(address _signer) external onlyOwner { require(_signer != address(0), "ZERO_SIGNER");
    authorizedSigner = _signer;
  says: the owner can store any non-zero address as the new signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x36dc69c8256d11d32fbc9218f332b95c61520f66'
  file: MintManager.sol
  line: 53
  has: require(msg.sender == owner, "NOT_OWNER");
  says: onlyOwner functions take the owner's direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pool
  source: '0x36dc69c8256d11d32fbc9218f332b95c61520f66'
  file: MintManager.sol
  line: 21
  has: '// Paid Mint Pool: 735,000,000 SUMMON / 21,000 total shares = 35,000 SUMMON per share'
  says: the tokens held are the sale's mint pool
  for:
  - whose
- id: treasury
  source: '0x36dc69c8256d11d32fbc9218f332b95c61520f66'
  file: MintManager.sol
  line: 180
  has: '(bool ok,) = treasury.call{value: msg.value}("");'
  says: the buyer's ETH goes straight to the treasury, not held here
  for:
  - whose
- id: owner
  call: '0x36dc69c8256d11d32fbc9218f332b95c61520f66'
  fn: owner()(address)
  is: '0x33e0d839637986b80dc8ececca29e79ed598f92f'
  says: the owner who can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x33e0d839637986b80dc8ececca29e79ed598f92f'
  is: empty
  says: the owner has no code
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x33e0d839637986b80dc8ececca29e79ed598f92f'
  is: 15
  says: the owner has sent 15 transactions
  for:
  - notes
- id: signer
  call: '0x36dc69c8256d11d32fbc9218f332b95c61520f66'
  fn: authorizedSigner()(address)
  is: '0x05b65256ba3bde499ddb195bf474d77097126419'
  says: the stored signer
  for:
  - evidence-2
- id: signercode
  code: '0x05b65256ba3bde499ddb195bf474d77097126419'
  is: empty
  says: the signer has no code
  for:
  - evidence-2
- id: treasurycode
  call: '0x36dc69c8256d11d32fbc9218f332b95c61520f66'
  fn: treasury()(address)
  is: '0x0d88d0708b9e9e436bc7461587b82028c4f915cd'
  says: the treasury that receives the ETH
  for:
  - notes
- id: treasuryempty
  code: '0x0d88d0708b9e9e436bc7461587b82028c4f915cd'
  is: empty
  says: the treasury has no code
  for:
  - notes
- id: paused
  call: '0x36dc69c8256d11d32fbc9218f332b95c61520f66'
  fn: paused()(bool)
  is: false
  says: the sale is not paused
  for:
  - evidence-3
  - what
- id: balance
  call: '0x24b428970532eebd074623e2e8087698f9554d87'
  fn: balanceOf(address)(uint256)
  args:
  - '0x36dc69c8256d11d32fbc9218f332b95c61520f66'
  is: '734993000000000000000000000'
  says: the contract holds 734993000000000000000000000 raw SUMMON
  for:
  - evidence-3
  - what
  - whose
- id: decimals
  call: '0x24b428970532eebd074623e2e8087698f9554d87'
  fn: decimals()(uint8)
  is: 18
  says: SUMMON has 18 decimals, so the balance is 734,993,000 SUMMON
  for:
  - evidence-3
  - what
- id: token
  call: '0x36dc69c8256d11d32fbc9218f332b95c61520f66'
  fn: token()(address)
  is: '0x24b428970532eebd074623e2e8087698f9554d87'
  says: the token the sale sends
  for:
  - what
- id: minted
  call: '0x36dc69c8256d11d32fbc9218f332b95c61520f66'
  fn: totalShareUnitsMinted()(uint256)
  is: 2
  says: 2 share units have been sold
  for:
  - evidence-3
- id: no1271
  bytecode: '0x36dc69c8256d11d32fbc9218f332b95c61520f66'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - notes
- id: no1271old
  bytecode: '0x36dc69c8256d11d32fbc9218f332b95c61520f66'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 selector
  for:
  - notes
- id: gas
  bytecode: '0x36dc69c8256d11d32fbc9218f332b95c61520f66'
  has: 60019060a0016020604051602081039080840390855afa
  says: the call to precompile 1 passes GAS to STATICCALL
  for:
  - notes
- id: symbol
  call: '0x24b428970532eebd074623e2e8087698f9554d87'
  fn: symbol()(string)
  is: SUMMON
  says: the token is SUMMON
  for:
  - what
- id: maxstd
  call: '0x36dc69c8256d11d32fbc9218f332b95c61520f66'
  fn: maxStandardUnitsPerWallet()(uint256)
  is: 1000
  says: a buyer can mint up to 1000 standard units
  for:
  - notes
- id: maxfb
  call: '0x36dc69c8256d11d32fbc9218f332b95c61520f66'
  fn: maxFallbackUnitsPerWallet()(uint256)
  is: 200
  says: a buyer can mint up to 200 fallback units
  for:
  - notes
- id: perunit
  call: '0x36dc69c8256d11d32fbc9218f332b95c61520f66'
  fn: TOKEN_PER_SHARE_UNIT()(uint256)
  is: '3500000000000000000000'
  says: each share unit sends 3500000000000000000000 raw SUMMON
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-36dc69c8, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MintManager: sells SUMMON for ETH only with an ECDSA approval from the stored authorizedSigner;
    there is no ERC-1271 path, and the owner (no code) can replace the signer with setAuthorizedSigner. Live: not
    paused, 2 units sold against a 1.47e12 cap, and it holds 734,993,000 SUMMON. LOW -> INFORMATIONAL PQ-17, liveness;
    whose operator (a paid mint pool, with ETH going to the treasury). The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms both mints require the replaceable ECDSA signer; pinned reads establish a live, funded sale and an owner able to rotate it. No duplicate is listed."
  claims: "091537643458ca525fb2b8e6916a1edd27595338d8221589c5bb15843a378318"
related: []
---

## What happens

This sale sends SUMMON tokens to a buyer who pays ETH when its stored signer has approved the purchase with ECDSA; it is not paused and holds 734,993,000 SUMMON. If the signer's account takes real code, sales stop until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [mintWithTweet and mintFallback](https://etherscan.io/address/0x36dc69c8256d11d32fbc9218f332b95c61520f66#code) recover the buyer's approval with ECDSA and require it to equal the stored signer.
- The [owner](https://etherscan.io/address/0x33e0d839637986b80dc8ececca29e79ed598f92f), an account without code, can replace the signer with setAuthorizedSigner; the current signer has no code.
- The sale is [not paused](https://etherscan.io/address/0x36dc69c8256d11d32fbc9218f332b95c61520f66#code) and holds 734,993,000 SUMMON; 2 share units have been sold.

## Reviewer notes

### Mechanism

mintWithTweet (lines 146-187) and mintFallback (lines 190-229) require, in order: not paused, the deadline not passed, a fresh string nonce, the exact ETH price per share unit, and the buyer's per-wallet unit limit (1,000 and 200 units). They hash the order as EIP-712 typed data, recover it in _recover (lines 121-136) with the ecrecover builtin, which forwards all remaining gas, and require the result to equal the stored authorizedSigner (lines 174 and 216). They then mark the nonce, forward the ETH to the treasury and send shareUnits times 3500000000000000000000 raw SUMMON to the buyer, which the contract's own balance must cover (line 140). setAuthorizedSigner (lines 93-97) is onlyOwner and accepts any non-zero address. At block 26,438,999: paused is false; the signer 0x05b6...6419 has no code; the owner 0x33e0...f92f has no code and has sent 15 transactions; the treasury 0x0d88...15cd has no code; the contract holds 734993000000000000000000000 raw SUMMON (18 decimals) and 2 share units have been sold. The signed path is live.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code holds neither selector 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a fixed gas amount: the call to the recovery precompile passes GAS to STATICCALL, so it forwards all remaining gas.
- Ruled out: a closed path: the sale is not paused, the signer and the owner are accounts without code, and the contract holds tokens to sell.
- Ruled out: a rated finding: each approval is checked in the same call that uses it, and no other party holds a signature it acted on.
- Ruled out: copies: the dossier names no other address running this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
