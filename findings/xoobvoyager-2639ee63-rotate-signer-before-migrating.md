---
id: xoobvoyager-2639ee63-rotate-signer-before-migrating
format: 2
title: XOOB Voyagers mints stop if the signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Mints break only if the signing key moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2639ee63978e2e36939bd64a6e85eb0a68d167b8'
  name: XOOBVoyager
  code: verified
  code_url: https://etherscan.io/address/0x2639ee63978e2e36939bd64a6e85eb0a68d167b8#code
  copies: 2
  family: 1b48fde2791cfd3a16c1afd187db5b0e
  upgradeable: 'no'
  admin: '0x3c5bc6a2544a3d0edf5dfddcbb819c9f8df7747d'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Replace the signing key with setSignee before moving that key's account to real code.
evidence_level: source
checks:
- id: verify
  source: '0x2639ee63978e2e36939bd64a6e85eb0a68d167b8'
  file: contracts/XOOBMisfits/XOOBMisfits.sol
  line: 154
  has: return recoverSigner(ethSignedMessageHash, signature) == signer;
  says: the recovered address must equal the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x2639ee63978e2e36939bd64a6e85eb0a68d167b8'
  file: contracts/XOOBMisfits/XOOBMisfits.sol
  line: 183
  has: return ecrecover(ethSignedMessageHash, v, r, s);
  says: the signer is recovered with plain ecrecover
  for:
  - evidence-1
  - what
- id: mintauth
  source: '0x2639ee63978e2e36939bd64a6e85eb0a68d167b8'
  file: contracts/XOOBMisfits/XOOBMisfits.sol
  lines:
  - 103
  - 104
  has: 'require(verify(message, signature, _signee), "XOOBVoyager: Not signed by signee");'
  says: every mint requires a signature by the stored signee
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2639ee63978e2e36939bd64a6e85eb0a68d167b8'
  file: contracts/XOOBMisfits/XOOBMisfits.sol
  lines:
  - 119
  - 121
  has: function setSignee(address newSignee) external onlyOwner {
  says: the owner replaces the signee
  for:
  - action
  - evidence-2
  - justification
  - what
- id: backend
  source: '0x2639ee63978e2e36939bd64a6e85eb0a68d167b8'
  file: contracts/XOOBMisfits/XOOBMisfits.sol
  line: 14
  has: Payable mint with backend signature.
  says: the signee is the team's backend key
  for:
  - action
- id: owner
  call: '0x2639ee63978e2e36939bd64a6e85eb0a68d167b8'
  fn: owner()(address)
  is: '0x3c5bc6a2544a3d0edf5dfddcbb819c9f8df7747d'
  says: the owner that can call setSignee
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x3c5bc6a2544a3d0edf5dfddcbb819c9f8df7747d'
  is: 16
  says: the owner has sent 16 transactions, so it is a live key
  for:
  - action
- id: signee
  call: '0x2639ee63978e2e36939bd64a6e85eb0a68d167b8'
  fn: signee()(address)
  is: '0x54c8579902e7d739a5fec0701aea1d7630f72c90'
  says: the signing key is set
  for:
  - action
- id: signeecode
  code: '0x54c8579902e7d739a5fec0701aea1d7630f72c90'
  is: empty
  says: the signing key's account has no code yet
  for:
  - action
- id: price
  call: '0x2639ee63978e2e36939bd64a6e85eb0a68d167b8'
  fn: mintPrice()(uint256)
  is: '12500000000000000'
  says: a mint costs 0.0125 ETH
  for:
  - what
- id: supply
  call: '0x2639ee63978e2e36939bd64a6e85eb0a68d167b8'
  fn: totalSupply()(uint256)
  is: '961'
  says: 961 NFTs are minted
  for:
  - what
- id: max
  call: '0x2639ee63978e2e36939bd64a6e85eb0a68d167b8'
  fn: maxSupply()(uint256)
  is: '2222'
  says: the cap is 2,222
  for:
  - what
- id: withdraw
  source: '0x2639ee63978e2e36939bd64a6e85eb0a68d167b8'
  file: contracts/XOOBMisfits/XOOBMisfits.sol
  lines:
  - 143
  - 145
  has: to.transfer(address(this).balance);
  says: mint proceeds go to whoever the owner names
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2639ee63978e2e36939bd64a6e85eb0a68d167b8'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
- id: selfnft
  call: '0x2639ee63978e2e36939bd64a6e85eb0a68d167b8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2639ee63978e2e36939bd64a6e85eb0a68d167b8'
  is: '0'
  says: the contract holds none of its own NFTs
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2639ee63, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: XOOB Voyagers: every mint and batch mint must be signed by the one stored signing key (plain
    ecrecover, no ERC-1271 path, no direct mint); the owner, a live account, replaces it with setSignee. Sale open
    (961 of 2,222 minted). PQ-17 migration notice, INFORMATIONAL (was LOW). Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; one stored key a live party replaces, a PQ-17 INFORMATIONAL notice"
  claims: "83f2f204c09c2d181c20f41e8e8d91cd0bf8ffd8cb4dfebcae3c3e47d4c243f6"
related: []
---

## What happens

XOOB Voyagers sells NFTs at 0.0125 ETH each; 961 of 2,222 are minted. Each mint needs a message signed with ECDSA by one stored signing key. If that key's account takes real code, every mint fails until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x2639ee63978e2e36939bd64a6e85eb0a68d167b8#code) recovers the mint signature with ecrecover and requires it to equal the stored signing key.
- The [owner](https://etherscan.io/address/0x3c5bc6a2544a3d0edf5dfddcbb819c9f8df7747d) can replace the signing key with setSignee.

## Reviewer notes

### Mechanism

mint and mintBatch call _mintAuthorized (lines 102-113), which requires a set _signee and verify(message, signature, _signee). verify (lines 151-155) hashes the message with the Ethereum signed-message prefix and compares recoverSigner's result, a plain ecrecover (line 183), with the stored signee. There is no ERC-1271 path. setSignee (lines 119-121, onlyOwner) replaces the key. At block 26,438,999 the signee 0x54c8...2c90 is an account without code and nonce 0 (an off-chain backend key, per the contract's header comment), and the owner 0x3c5b...747d is an account without code with nonce 16. The sale is open: mintPrice 0.0125 ETH, totalSupply 961 below maxSupply 2,222. The contract holds 0 ETH and none of its own NFTs; withdraw (onlyOwner) sends mint proceeds to the owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signee with code: verify compares only the ecrecover result (lines 151-155, 181-184).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a direct mint without a signature: mint and mintBatch both go through _mintAuthorized; the source has no owner mint.
- Ruled out: a dead setter: the owner is an account without code that has sent 16 transactions.
- Ruled out: the one other address running this code is not this card; it needs its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
