---
id: oldmastermemeswrapper-ace2599d-rotate-signer-before-migrating
format: 2
title: Old Master Memes community sale stops if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code, and the owner can set another signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xace2599d915d8601816b86c3f962bc7fc54eb6d0'
  name: OldMasterMemesWrapper
  code: verified
  code_url: https://etherscan.io/address/0xace2599d915d8601816b86c3f962bc7fc54eb6d0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb25269b24c367beb9eb7102d569b10d86a3b1a44'
value:
  usd: 559
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setCommunitySaleSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xace2599d915d8601816b86c3f962bc7fc54eb6d0'
  file: contracts/OldMasterMemesWrapper.sol
  line: 273
  has: return _omm_contract.presaleSigner() == ecrecover(
  says: the recovered address is compared with the presale signer stored in the token contract
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0xace2599d915d8601816b86c3f962bc7fc54eb6d0'
  file: contracts/OldMasterMemesWrapper.sol
  line: 76
  has: if(!_verifySignature(wallet, maxAmount, timestamp, signature)) revert InvalidSignature();
  says: the community mint reverts unless the signature verifies
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xace2599d915d8601816b86c3f962bc7fc54eb6d0'
  file: contracts/OldMasterMemesWrapper.sol
  lines:
  - 132
  - 134
  has: _omm_contract.setPresaleSigner(_communitySaleSigner);
  says: the wrapper's owner sets a new presale signer on the token contract
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate2
  source: '0xace2599d915d8601816b86c3f962bc7fc54eb6d0'
  file: contracts/OldMasterMemes.sol
  lines:
  - 220
  - 222
  has: presaleSigner = _presaleSigner;
  says: the token contract's owner replaces the stored presale signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ommowner
  call: '0xf7cf6747c81829585f18e8021d267fd4866e5189'
  fn: owner()(address)
  is: '0xace2599d915d8601816b86c3f962bc7fc54eb6d0'
  says: the token contract's owner is this wrapper
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xace2599d915d8601816b86c3f962bc7fc54eb6d0'
  fn: owner()(address)
  is: '0xb25269b24c367beb9eb7102d569b10d86a3b1a44'
  says: the wrapper's owner, which can call setCommunitySaleSigner
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0xf7cf6747c81829585f18e8021d267fd4866e5189'
  fn: presaleSigner()(address)
  is: '0x6a0d704eed1772d1926f87740cd18ca016dd0229'
  says: the presale signer the community sale checks
  for:
  - what
- id: signercode
  code: '0x6a0d704eed1772d1926f87740cd18ca016dd0229'
  is: empty
  says: the signer has no code at the block, so it still signs here
  for:
  - notes
- id: inactive
  call: '0xace2599d915d8601816b86c3f962bc7fc54eb6d0'
  fn: communitySaleIsActive()(bool)
  is: 'false'
  says: the community sale is switched off at the block
  for:
  - what
- id: mintidx
  source: '0xace2599d915d8601816b86c3f962bc7fc54eb6d0'
  file: contracts/OldMasterMemes.sol
  lines:
  - 229
  - 230
  has: mintIndex += 1;
  says: a mint increments mintIndex
  for:
  - what
- id: idxthen
  call: '0xf7cf6747c81829585f18e8021d267fd4866e5189'
  fn: mintIndex()(uint256)
  is: '946'
  at: 14600000
  says: 946 tokens minted by block 14,600,000
  for:
  - what
- id: idxnow
  call: '0xf7cf6747c81829585f18e8021d267fd4866e5189'
  fn: mintIndex()(uint256)
  is: '946'
  says: 'still 946 at the block: nothing minted in between'
  for:
  - what
- id: withdraw
  source: '0xace2599d915d8601816b86c3f962bc7fc54eb6d0'
  file: contracts/OldMasterMemesWrapper.sol
  lines:
  - 212
  - 214
  has: function emergencyWithdraw() external onlyOwner {
  says: the ETH this contract holds is sale revenue the owner withdraws
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xace2599d915d8601816b86c3f962bc7fc54eb6d0'
  is: '310000000000000000'
  says: the contract holds 0.31 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ace2599d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OldMasterMemes wrapper: its community sale mints only for wallets whose pass recovers (ECDSA)
    to the presale signer the token contract stores; the wrapper''s live owner can set another with setCommunitySaleSigner
    first. A migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL. The sale is off and mintIndex
    is unchanged since block 14,600,000 (state reads at both ends). The refuter agreed.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySignature (OldMasterMemesWrapper.sol:273) compares ecrecover with the token's presaleSigner, setCommunitySaleSigner (line 132) rotates it, and node reads match signer, owners and mintIndex."
  claims: "706645bd6ed545a451a23024ccf9923000e1556eee465bfa632bf1dc6d4cae33"
related: []
---

## What happens

Its community sale mints only for wallets signed by the presale signer the token contract stores. If that signer's account takes real code, the sale refuses every buyer until the owner sets another; an EIP-7702 delegation works. The sale is off, and no token has been minted since block 14,600,000.

## Evidence

- [communitySaleMintOMM](https://etherscan.io/address/0xace2599d915d8601816b86c3f962bc7fc54eb6d0#code) requires a signature that recovers to the token contract's presale signer.
- [setCommunitySaleSigner](https://etherscan.io/address/0xace2599d915d8601816b86c3f962bc7fc54eb6d0#code) lets this contract's owner replace that signer, as the token contract's owner.

## Reviewer notes

### Mechanism

communitySaleMintOMM (OldMasterMemesWrapper.sol, lines 64-83) requires communitySaleIsActive, msg.sender == wallet, and _verifySignature (lines 262-274), which compares ecrecover over the EIP-191 hash of (wallet, maxAmount, timestamp) with presaleSigner() read from the token contract 0xf7cf6747c81829585f18e8021d267fd4866e5189. That token contract's owner is this wrapper; its setPresaleSigner (OldMasterMemes.sol line 220) is onlyOwner, reached through the wrapper's onlyOwner setCommunitySaleSigner (line 132). The wrapper's owner 0xb25269b24c367beb9eb7102d569b10d86a3b1a44 is an account without code. The presale signer 0x6a0d704eed1772d1926f87740cd18ca016dd0229 has no code at the block. communitySaleIsActive is false at the block; the owner can toggle it back (line 168). mintIndex is 946 at blocks 14,600,000 and 26,438,999, and every mint path increments it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifySignature has none (lines 262-274).
- Ruled out: a direct call by the signer doing the same act: the signer has no function of its own; mintForCommunity (line 136) is the owner's, another key; the public mintOMM (line 53) needs no signature and is a separate sale at its own price, also off at the block.
- Ruled out: a rated issue: the recovery forwards all gas (plain ecrecover), and no signature is checked later by another party.
- Ruled out: the token contract's own presaleMintOMM uses the same signer; its presale is off at the block and its owner is this wrapper, which has no function to toggle that presale.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
