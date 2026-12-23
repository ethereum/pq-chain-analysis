---
id: multisigpoolv2-22a97bd8-rotate-signer-before-migrating
format: 2
title: Pool withdrawal signers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until two of three signers move to real code; the owner Safe can replace any signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22a97bd8e8bb284433d867b04fcb2369f35aa6d3'
  name: MultiSigPoolV2
  code: verified
  code_url: https://etherscan.io/address/0x22a97bd8e8bb284433d867b04fcb2369f35aa6d3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9836f91a34855741bbb577a29c6b7cfa4602b11a'
value:
  usd: 2449
  whose: users
  basis: held
activity:
  txs_90d: 128
impact: liveness
action: Replace a signer with setSigners, through the owner Safe, before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x22a97bd8e8bb284433d867b04fcb2369f35aa6d3'
  file: src/MultiSigPoolV2.sol
  line: 310
  has: require(ECDSA.recover(digest, signatures[index]) == signer, "invalid signer");
  says: each signature is recovered with ECDSA and must equal the named signer
  for:
  - evidence-1
  - justification
  - what
- id: allowed
  source: '0x22a97bd8e8bb284433d867b04fcb2369f35aa6d3'
  file: src/MultiSigPoolV2.sol
  line: 309
  has: require(isAllowedSigner(signer), "not allowed signer");
  says: each named signer must be in the stored signer list
  for:
  - evidence-1
  - what
- id: two
  source: '0x22a97bd8e8bb284433d867b04fcb2369f35aa6d3'
  file: src/MultiSigPoolV2.sol
  line: 302
  has: require(allSigners.length >= 2 && allSigners.length <= signers.length
  says: at least two signers must sign
  for:
  - evidence-1
  - justification
  - what
- id: three
  source: '0x22a97bd8e8bb284433d867b04fcb2369f35aa6d3'
  file: src/MultiSigPoolV2.sol
  line: 351
  has: require(allowedSigners.length == 3
  says: the stored signer set always has three signers
  for:
  - what
- id: w-eth
  source: '0x22a97bd8e8bb284433d867b04fcb2369f35aa6d3'
  file: src/MultiSigPoolV2.sol
  line: 195
  has: _verifySignatures(operationHash, allSigners, signatures);
  says: withdrawETH checks the signer signatures
  for:
  - what
- id: w-erc20
  source: '0x22a97bd8e8bb284433d867b04fcb2369f35aa6d3'
  file: src/MultiSigPoolV2.sol
  line: 233
  has: _verifySignatures(operationHash, allSigners, signatures);
  says: withdrawErc20 checks the signer signatures
  for:
  - what
- id: w-mpc
  source: '0x22a97bd8e8bb284433d867b04fcb2369f35aa6d3'
  file: src/MultiSigPoolV2.sol
  line: 278
  has: _verifySignatures(operationHash, allSigners, signatures);
  says: withdrawErc20ForMPC checks the signer signatures
  for:
  - what
- id: rotate
  source: '0x22a97bd8e8bb284433d867b04fcb2369f35aa6d3'
  file: src/MultiSigPoolV2.sol
  lines:
  - 100
  - 101
  has: function setSigners(address[] memory allowedSigners) external onlyOwner {
  says: the owner can replace the signer set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x22a97bd8e8bb284433d867b04fcb2369f35aa6d3'
  fn: owner()(address)
  is: '0x9836f91a34855741bbb577a29c6b7cfa4602b11a'
  says: the owner is this Safe
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe-threshold
  call: '0x9836f91a34855741bbb577a29c6b7cfa4602b11a'
  fn: getThreshold()(uint256)
  is: '4'
  says: the owner Safe needs four signatures
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe-owners
  call: '0x9836f91a34855741bbb577a29c6b7cfa4602b11a'
  fn: getOwners()(address[])
  is:
  - '0x523151a0c8f35c838b4c827bbb4c227f47ddbf1b'
  - '0xb81968fb2bf874e52e1b1302d80a9a25a94e42fd'
  - '0x7cba2b6bd44a6e96980139f35501d8828c661382'
  - '0xd4c7f4c9881bbd58c9c5e9448bce0ddd57cd3076'
  - '0xaacaabb2d8355d9eaa244bcf3fdd5f4a8ee05381'
  says: the owner Safe has five owners
  for:
  - evidence-2
  - what
- id: enabled
  call: '0x22a97bd8e8bb284433d867b04fcb2369f35aa6d3'
  fn: withdrawEnabled()(bool)
  is: 'true'
  says: withdrawals are enabled at the block
  for:
  - what
- id: signer0
  call: '0x22a97bd8e8bb284433d867b04fcb2369f35aa6d3'
  fn: signers(uint256)(address)
  args:
  - '0'
  is: '0xc27af25c07e3ab40aca7da5ee75b306bb06bc856'
  says: first stored signer
  for:
  - notes
- id: signer1
  call: '0x22a97bd8e8bb284433d867b04fcb2369f35aa6d3'
  fn: signers(uint256)(address)
  args:
  - '1'
  is: '0x887291b9f5f029c0ce37e310f0f2f6b7d723f5fc'
  says: second stored signer
  for:
  - notes
- id: signer2
  call: '0x22a97bd8e8bb284433d867b04fcb2369f35aa6d3'
  fn: signers(uint256)(address)
  args:
  - '2'
  is: '0x34ec453a668a50852df6f9e7e3e912deaf3da46c'
  says: third stored signer
  for:
  - notes
- id: signer0-code
  code: '0xc27af25c07e3ab40aca7da5ee75b306bb06bc856'
  is: empty
  says: the first signer has no code
  for:
  - notes
- id: signer1-code
  code: '0x887291b9f5f029c0ce37e310f0f2f6b7d723f5fc'
  is: empty
  says: the second signer has no code
  for:
  - notes
- id: signer2-code
  code: '0x34ec453a668a50852df6f9e7e3e912deaf3da46c'
  is: empty
  says: the third signer has no code
  for:
  - notes
- id: no1271
  selector: '0x22a97bd8e8bb284433d867b04fcb2369f35aa6d3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the pool never asks a signer through ERC-1271
  for:
  - what
- id: deposit
  source: '0x22a97bd8e8bb284433d867b04fcb2369f35aa6d3'
  file: src/MultiSigPoolV2.sol
  line: 163
  has: function depositERC20(IERC20 token, uint256 amount) public nonReentrant returns (uint256) {
  says: anyone can deposit tokens into the pool
  for:
  - whose
- id: mpc-user
  source: '0x22a97bd8e8bb284433d867b04fcb2369f35aa6d3'
  file: src/MultiSigPoolV2.sol
  line: 252
  has: fromUser The user address that requested the withdrawal.
  says: withdrawals are made on users' requests
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-22a97bd8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MultiSigPoolV2 (verified): withdrawals need ECDSA signatures from 2 of its 3 stored signers,
    no ERC-1271 path; the owner, a 4-of-5 Safe 1.4.1, can replace them with setSigners: migration notice, INFORMATIONAL
    (PQ-17), down from the study''s LOW. The MPC withdrawal''s own user signature is a separate issue. The refuter
    agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySignatures needs >=2 stored signers each via ECDSA.recover (lines 302-310); setSigners is onlyOwner, owner a 4-of-5 Safe; all three withdrawals call it"
  claims: "bd74ddb0ee5f2874d6c29c54d80b6dfa838a880be604b59f1cd817eb66dd7c2d"
related: []
---

## What happens

This pool pays out ETH and tokens only when two of its three stored signers sign the withdrawal with ECDSA. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. If two signers move, withdrawals stop until the owner, a 4-of-5 Safe, replaces them.

## Evidence

- [_verifySignatures](https://etherscan.io/address/0x22a97bd8e8bb284433d867b04fcb2369f35aa6d3#code) requires at least two allowed signers, each recovered with ECDSA.
- [setSigners](https://etherscan.io/address/0x22a97bd8e8bb284433d867b04fcb2369f35aa6d3#code) lets the owner, a Safe that needs 4 of its 5 owners, replace the three signers.

## Reviewer notes

### Mechanism

withdrawETH (lines 185-205), withdrawErc20 (218-240) and withdrawErc20ForMPC (256-285) are the only functions that send funds out; each calls _verifySignatures (301-313), which requires 2 to 3 signer addresses in ascending order, each in the stored signers array (isAllowedSigner) and each equal to ECDSA.recover of the order hash. setSigners (100-103) is onlyOwner and installs exactly three distinct non-zero signers (_setSigners, 350-360). At block 26,438,999 the owner is a Safe 1.4.1 with threshold 4 of 5 owners; the three signers have no code; withdrawals are enabled. Under EIP-8151 a signer whose account has real code no longer recovers, so it cannot count; with two such signers no withdrawal passes until the owner rotates them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: _verifySignatures uses ECDSA.recover only (line 310), and the ERC-1271 selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a withdrawal path without signer signatures: the owner and admin functions set signers, admin, flags and token lists only; no function sends funds out without _verifySignatures.
- Ruled out: a key that is unset or already code: signers(0..2) are three non-zero addresses with empty code at the block.
- Ruled out: an owner nobody can act through: owner() is a Safe 1.4.1 with 5 owners and threshold 4.
- Ruled out: withdrawErc20ForMPC also checks a user's own ECDSA signature (line 274); a user whose account takes real code loses only that path, while withdrawErc20 needs no user signature. That is a separate lost-shortcut point, not folded in here.
- Ruled out: a failure under EIP-8151 alone: the recovery goes through Solidity's ecrecover with all gas forwarded (no fixed gas), and the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
