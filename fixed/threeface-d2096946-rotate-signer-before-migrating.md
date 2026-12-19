---
id: threeface-d2096946-rotate-signer-before-migrating
format: 2
title: THREEFACE token binding stops if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the binding signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd20969460645add745f3f490d0f7aee1be60b741'
  name: THREEFACE
  code: verified
  code_url: https://etherscan.io/address/0xd20969460645add745f3f490d0f7aee1be60b741#code
  copies: 1
  upgradeable: 'no'
  admin: '0x41fb9227c703086b2d908e177a692edcd3d7de2c'
value:
  usd: 6927
  whose: operator
  basis: held
activity:
  txs_90d: 107
impact: liveness
action: Set a new binding signer with setThreefaceSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd20969460645add745f3f490d0f7aee1be60b741'
  file: contracts/DigiSigHelper.sol
  lines:
  - 21
  - 22
  has: if (signatureSigner != expectedSigner) revert InvalidSignature();
  says: the signature is recovered with ECDSA and must equal the expected signer, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0xd20969460645add745f3f490d0f7aee1be60b741'
  file: contracts/3FACEBase.sol
  lines:
  - 700
  - 701
  has: return _verify(dataHash, threefaceSignature, _threefaceSigner);
  says: the binding hash must be signed by the stored _threefaceSigner
  for:
  - evidence-1
  - justification
  - what
- id: bind
  source: '0xd20969460645add745f3f490d0f7aee1be60b741'
  file: contracts/3FACEBase.sol
  lines:
  - 620
  - 628
  has: _verifyThreefaceBinding(msg.sender, tokenId, generation, userUri, threefaceSignature);
  says: binding needs the token's owner as caller and checks the signer's signature
  for:
  - evidence-1
  - what
- id: refund
  source: '0xd20969460645add745f3f490d0f7aee1be60b741'
  file: contracts/3FACEBase.sol
  lines:
  - 633
  - 634
  has: payable(msg.sender).transfer(bindingRefundAmount);
  says: a first binding with refunding enabled pays the refund amount to the holder
  for:
  - what
- id: setter
  source: '0xd20969460645add745f3f490d0f7aee1be60b741'
  file: contracts/3FACEBase.sol
  lines:
  - 201
  - 203
  has: function setThreefaceSigner(address __newSigner) external onlyOwner {
  says: the owner can replace the binding signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xd20969460645add745f3f490d0f7aee1be60b741'
  fn: owner()(address)
  is: '0x41fb9227c703086b2d908e177a692edcd3d7de2c'
  says: the owner who can call setThreefaceSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x41fb9227c703086b2d908e177a692edcd3d7de2c'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an account with an EIP-7702 delegation, so it can still act
  for:
  - action
  - evidence-2
  - justification
- id: signerslot
  storage: '0xd20969460645add745f3f490d0f7aee1be60b741'
  slot: 29
  is: '0x000000000000000000000000f6115391984741c0d04a06c24aee6a3ee68cfbfe'
  says: the stored binding signer is 0xf6115391984741c0d04a06c24aee6a3ee68cfbfe
  for:
  - what
- id: minterslot
  storage: '0xd20969460645add745f3f490d0f7aee1be60b741'
  slot: 30
  is: '0x000000000000000000000000dab1a1854214684ace522439684a145e62505233'
  says: the next slot holds the remote minter set in the constructor, which places the signer in slot 29
  for:
  - notes
- id: signercode
  code: '0xf6115391984741c0d04a06c24aee6a3ee68cfbfe'
  is: empty
  says: the signer's account has no code at the block, so it signs today
  for:
  - notes
- id: allowed
  call: '0xd20969460645add745f3f490d0f7aee1be60b741'
  fn: isBindingAllowed()(bool)
  is: true
  says: binding is enabled at the block
  for:
  - what
- id: refunding
  call: '0xd20969460645add745f3f490d0f7aee1be60b741'
  fn: isRefundingEnabled()(bool)
  is: true
  says: refunds on first binding are enabled at the block
  for:
  - what
- id: refundamt
  call: '0xd20969460645add745f3f490d0f7aee1be60b741'
  fn: bindingRefundAmount()(uint256)
  is: 3000000000000000
  says: the refund is 0.003 ETH
  for:
  - what
- id: splits
  source: '0xd20969460645add745f3f490d0f7aee1be60b741'
  file: contracts/3FACESplits.sol
  lines:
  - 5
  - 10
  has: uint256[] internal splits = [75, 25];
  says: the ETH the contract holds is split between two team payees, one of them the owner
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d2096946, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17). ThreeFace binds a token to new artwork only with
    an ECDSA signature from one stored signer (slot 29, no code), with no ERC-1271 path; binding is on at the block,
    and the owner (an account with an EIP-7702 delegation) can replace the signer with setThreefaceSigner. The 3.84
    ETH goes to two team payees, so whose is operator. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyThreefaceBinding (3FACEBase.sol:700-701) requires ECDSA recovery equal to _threefaceSigner; setThreefaceSigner (201-203) is onlyOwner; node confirms signer slot, flags and live owner"
  claims: "2032f913b5065048ab137f6d8c23145c6c88ed9dbcc0d78194f56f703b7a4e41"
related: []
---

## What happens

Holders bind a token to new artwork only with an ECDSA signature from one stored signer key; binding is enabled at the block and the first binding refunds 0.003 ETH. If that key's account takes real code, binding stops until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xd20969460645add745f3f490d0f7aee1be60b741#code) recovers the binding signature with ECDSA and requires the stored signer.
- Its [owner](https://etherscan.io/address/0x41fb9227c703086b2d908e177a692edcd3d7de2c) can replace the signer with setThreefaceSigner.

## Reviewer notes

### Mechanism

bindToUser (3FACEBase.sol 507-513) calls _bindToUser (616-637): binding must be allowed (canBind flag), the caller must own the token, then _verifyThreefaceBinding (693-702) hashes sender, tokenId, generation and the URI fragment and calls DigiSigHelper._verify (lines 16-25), which recovers the eth-signed hash with OpenZeppelin ECDSA and reverts unless it equals _threefaceSigner. On a token's first binding with refunding enabled it pays bindingRefundAmount to the holder. setThreefaceSigner (201-203, onlyOwner) replaces the signer. Storage: slot 29 holds the signer 0xf6115391984741c0d04a06c24aee6a3ee68cfbfe (no code, nonce 0); slot 30 holds the remote minter set to the constant in the constructor, which confirms the layout. Flags slot 21 is 0x60: binding (bit 5) and refunding (bit 6) are on. The owner 0x41fb...de2c is an EOA with an EIP-7702 delegation and nonce 508, so it is live. The owner can also set a token's artwork without a signature through restoreUserFragment, an emergency path, not one for holders.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verify uses only ECDSA recover (DigiSigHelper.sol lines 21-22).
- Ruled out: a closed path: isBindingAllowed() and isRefundingEnabled() are true at the block, and the owner can toggle them.
- Ruled out: a direct path for holders without a signature: bindToUser is the only holder path; restoreUserFragment (lines 216-234) is onlyOwner.
- Ruled out: a rated signature-rechecked issue: a holder who has a binding signature has not acted on it irreversibly; nothing is paid for it.
- Ruled out: a break with nobody migrating: the recovery goes through the OpenZeppelin library with all gas; the refund is a 2,300-gas transfer to the holder, which EIP-8151 does not change.
- Ruled out: a project name: the source names NFTCulture only as the author of its library code, not as the team that runs this contract, so contract.project is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
