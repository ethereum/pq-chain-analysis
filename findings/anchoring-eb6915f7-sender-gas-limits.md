---
id: anchoring-eb6915f7-sender-gas-limits
format: 2
title: Anchoring calls with a tight gas limit can run out of gas after EIP-8151
status: candidate
severity: LOW
justification: A real call left 42,161 gas; EIP-8151 adds up to 3,100 to each of its up to 18 recoveries. Its sender
  sets the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb6915f71bb18bcd8a6763187fcb004ff91e8695'
  name: Anchoring
  code: verified
  code_url: https://etherscan.io/address/0xeb6915f71bb18bcd8a6763187fcb004ff91e8695#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Re-estimate the gas limit of anchorBlock transactions under EIP-8151 before it activates; their senders
  set it, no code fixes it.
evidence_level: onchain
checks:
- id: anchor-open
  source: '0xeb6915f71bb18bcd8a6763187fcb004ff91e8695'
  file: contracts/anchoring/Anchoring.sol
  line: 22
  has: function anchorBlock(bytes memory blockHeaderRawData, bytes[] memory signatures, address[] memory signers)
    public {
  says: anchorBlock is public, with no modifier
  for:
  - evidence-2
  - what
- id: ctor
  source: '0xeb6915f71bb18bcd8a6763187fcb004ff91e8695'
  file: contracts/anchoring/Anchoring.sol
  lines:
  - 17
  - 20
  has: validator = _validator; systemAnchoringBlockchainRid = _systemAnchoringBlockchainRid;
  says: the validator and the anchoring chain's RID are set in the constructor
  for:
  - notes
- id: rid-guard
  source: '0xeb6915f71bb18bcd8a6763187fcb004ff91e8695'
  file: contracts/anchoring/Anchoring.sol
  line: 25
  has: if (blockHeaderData.blockchainRid != systemAnchoringBlockchainRid) revert(
  says: anchorBlock accepts only a header of the stored anchoring chain
  for:
  - notes
- id: height-guard
  source: '0xeb6915f71bb18bcd8a6763187fcb004ff91e8695'
  file: contracts/anchoring/Anchoring.sol
  line: 26
  has: if (lastAnchoredHeight > 0 && blockHeaderData.height <= lastAnchoredHeight) revert(
  says: anchorBlock accepts only a height above the last anchored one
  for:
  - notes
- id: anchor-call
  source: '0xeb6915f71bb18bcd8a6763187fcb004ff91e8695'
  file: contracts/anchoring/Anchoring.sol
  line: 27
  has: 'if (!validator.isValidSignatures(blockHeaderData.blockRid, signatures, signers)) revert("Anchoring: block
    signature is invalid");'
  says: anchorBlock has the validator check the block's signatures in a plain external call, with no gas amount
    and no try
  for:
  - action
  - evidence-2
  - what
- id: fwd
  bytecode: '0xeb6915f71bb18bcd8a6763187fcb004ff91e8695'
  has: 638e1dbab8916102429187908790600401610c68565b602060405180830381865afa
  says: the isValidSignatures call (selector 8e1dbab8) is a STATICCALL that passes GAS, all remaining gas
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nofix-here
  bytecode: '0xeb6915f71bb18bcd8a6763187fcb004ff91e8695'
  has: 610bb8
  absent: true
  says: this code pushes the constant 3,000 nowhere
  for:
  - notes
- id: anchor-validator
  call: '0xeb6915f71bb18bcd8a6763187fcb004ff91e8695'
  fn: validator()(address)
  is: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  says: the stored validator is 0x988414f2
  for:
  - evidence-3
  - what
- id: rid
  call: '0xeb6915f71bb18bcd8a6763187fcb004ff91e8695'
  fn: systemAnchoringBlockchainRid()(bytes32)
  is: '0xb497391373bb74944193205eb37c84b0520d474f491e2ef4743f16f670db289b'
  says: the stored anchoring chain RID is set, and is the blockchain RID in the cited transaction's header
  for:
  - what
- id: cmp
  source: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 111
  has: return (prefixedProof.recover(signature) == signer || hash.recover(signature) == signer);
  says: each signature is recovered on the prefixed hash and, if that is not the named signer, on the plain hash
  for:
  - evidence-3
  - justification
  - what
- id: ecdsa
  source: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  file: contracts/utils/cryptography/ECDSA.sol
  line: 60
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses Solidity's ecrecover
  for:
  - evidence-3
  - what
- id: quorum
  source: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 105
  has: return (total - (total - 1) / 3);
  says: the check needs total - (total-1)/3 valid validator signatures, nine of twelve
  for:
  - what
- id: ecgas
  bytecode: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  has: 60019060a0016020604051602081039080840390855afa
  says: the validator's recovery is a STATICCALL to address 1 that passes GAS, all remaining gas
  for:
  - action
  - evidence-3
  - justification
  - what
- id: nofix-validator
  bytecode: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  has: 610bb8
  absent: true
  says: the validator's code pushes the constant 3,000 nowhere
  for:
  - notes
- id: count
  call: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  fn: getValidatorCount()(uint256)
  is: 12
  says: the validator set has twelve members at the block
  for:
  - what
- id: tx
  tx: '0x2bc53321429ccf4d60e7a4bce0934aaa68de860d45a9dd6cd2f119f365179c7f'
  to: '0xeb6915f71bb18bcd8a6763187fcb004ff91e8695'
  ok: true
  says: a real anchorBlock transaction to this contract with nine signatures and limit 236,701 used 194,540 and
    succeeded
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: sendcode
  code: '0xff92fcd841206f074e94fe550fdfbdcc1428063e'
  is: empty
  says: that transaction's sender is a plain account that sets its own gas limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rec-prefixed
  call: '0x0000000000000000000000000000000000000001'
  data: '0x92827063f3008bfee248157b3c4557ba0113b29f1a7adde3d763f2f8cfe2fb63000000000000000000000000000000000000000000000000000000000000001b7ff08070a6e2f717e18ecdc5f8934ed53ee54773befae032ef65261195533a691cacb56e02b86b34fb66dd719955d05546e99c584b78fa0d1bd7b3d44bb9b599'
  is: '0x000000000000000000000000c5aa534560c85717a8e5fd7ae53a625d6adead00'
  says: the transaction's first signature on the prefixed block RID recovers 0xc5aa…ad00, not its signer 0x1871…9593
  for:
  - notes
- id: rec-plain
  call: '0x0000000000000000000000000000000000000001'
  data: '0xea50294ed5d5f6886f72a2138f52cee3d184ebcab281f329c751573740c1cd67000000000000000000000000000000000000000000000000000000000000001b7ff08070a6e2f717e18ecdc5f8934ed53ee54773befae032ef65261195533a691cacb56e02b86b34fb66dd719955d05546e99c584b78fa0d1bd7b3d44bb9b599'
  is: '0x0000000000000000000000001871df77cd52f15493dd492c8cc0225700fc9593'
  says: the same signature on the plain block RID recovers its signer 0x1871…9593, a second recovery
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a successful recovery costs 3,100 more for an untouched account and 200 more for a touched one
  for:
  - evidence-1
  - justification
  - what
- id: height-then
  call: '0xeb6915f71bb18bcd8a6763187fcb004ff91e8695'
  fn: lastAnchoredHeight()(uint256)
  is: 32203601
  at: 26408232
  says: the anchored height after the cited transaction's block, the height in its header
  for:
  - what
- id: height-now
  call: '0xeb6915f71bb18bcd8a6763187fcb004ff91e8695'
  fn: lastAnchoredHeight()(uint256)
  is: 32377150
  says: the anchored height at the review block is higher, so anchoring went on after that transaction
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xeb6915f71bb18bcd8a6763187fcb004ff91e8695'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: hex
  call: '0x2b591e99afe9f32eaa6214f7b7629768c40eeb39'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeb6915f71bb18bcd8a6763187fcb004ff91e8695'
  is: 100000000
  says: the contract holds 100,000,000 base units of the HEX token at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-eb6915f7, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Anchoring contract: anchorBlock, open to any caller, records a block once its validator 0x988414f2
    accepts nine of twelve validators'' signatures, each with up to two recoveries; anchoring is live at the block.
    Placement: neither this contract nor the validator fixes a gas amount, both pass on all gas, so the limit that
    runs out is the transaction''s own and the card sits on the contract the transaction is sent to (the ruling
    on the lane''s task, 2026-12-11). A real call (0x2bc53321) used 194,540 of its 236,701 gas; the card states
    the figures and claims no failure. PQ-18 LOW, a candidate: the row''s dossier lists no replay, and the card
    asks for the runs. Fix: senders re-estimate their gas limit. Correction by the reader, before the refuter read
    it: one line of the notes that named the validator''s withdrawn card now says the validator''s own row is not
    affected. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: anchorBlock and its validator both pass on all gas; tx 0x2bc53321 used 194,540 of 236,701; figures stated, no failure claimed; anchoring stated live; candidate, replay asked for"
  claims: "6b7ba0045f1139006ec2f1e4ade971383f1e7ec98560d4fee48701afbb70d2a5"
related: [managedvalidator-988414f2-rotate-signer-before-migrating]
---

## What happens

This contract records a block once its validator contract accepts nine of twelve validators' signatures, each with up to two recoveries. Both pass on all gas, so the sender's gas limit decides. A real call used 194,540 of its 236,701 gas; EIP-8151 adds up to 3,100 per recovery. Anchoring is live.

## Evidence

- A [real anchoring transaction](https://etherscan.io/tx/0x2bc53321429ccf4d60e7a4bce0934aaa68de860d45a9dd6cd2f119f365179c7f) with nine signatures used 194,540 of its 236,701 gas limit; EIP-8151 adds up to 3,100 per recovery.
- [anchorBlock](https://etherscan.io/address/0xeb6915f71bb18bcd8a6763187fcb004ff91e8695#code) is open to any caller and passes the signatures to its validator in a plain call with all gas; the sender sets the limit.
- [The validator](https://etherscan.io/address/0x988414f24040429e0c0a595fc62ce5eabcdf767f#code) recovers each signature on the prefixed hash, then on the plain one, with all remaining gas.

## Reviewer notes

### Mechanism

anchorBlock (Anchoring.sol lines 22-32; public, no owner, pause or window) requires the anchoring chain's RID (line 25) and a rising height (line 26), then calls validator.isValidSignatures (line 27). RID and validator are set in the constructor; no setter. Which case applies: this code fixes no gas amount, the call is a STATICCALL that passes GAS; the validator 0x988414f2 fixes none either, its ecrecover is a STATICCALL to address 1 with GAS. So the limit that runs out is the transaction's own, set by its sender. The validator needs 9 of its 12 stored keys and recovers each signature on the prefixed hash, then, if that is not the signer, on the plain one (BaseManagedValidator.sol line 111). Tx 0x2bc53321 (block 26,408,232), a direct call from the plain account 0xff92fcd8, had limit 236,701 and used 194,540: 42,161 left. Recomputed locally from its input (recover_local.py): each of nine signatures recovers another address on the prefixed hash and its signer on the plain one (the first checked on the precompile): 18 recoveries, 17 of untouched accounts, one of the sender. By EIP-8151's prices that is 17 x 3,100 + 200 = 52,900 more: an estimate, not a replay; no failure is claimed. Its header has the stored RID and height 32,203,601, the anchored height after its block; the height is 32,377,150 at the block: live. Holdings: 0 ETH and 100,000,000 base units of HEX; no function here moves ETH or tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in code, here or in the validator: an opcode scan of both verified runtime codes finds GAS before every call; neither pushes the constant 3,000.
- Ruled out: A closed or dormant path: the guards are the fixed RID (the cited header's), a rising height and the validator's check (12 keys stored); the height rose after the cited transaction.
- Ruled out: Another signed step in the transaction: it is a direct call from an account with no code; its one log is AnchoredBlock from this contract.
- Ruled out: 'Holds nothing' is not claimed: an explorer's token list led to the HEX balance; whose funds is left empty.
- Ruled out: The validator 0x988414f2 as the card's place: it fixes no gas amount and the transaction is sent here, so by the ruling on this lane's task (2026-12-11) the card sits here. The validators' migration notice is the validator's own card.

### Questions

- This row's dossier lists no replay. Please add the today, eip8151 and eip8151_more_gas runs of tx 0x2bc53321429ccf4d60e7a4bce0934aaa68de860d45a9dd6cd2f119f365179c7f, so the card can say whether it fails as sent and succeeds with more gas, and how much more it used.
- Which team runs the anchoring senders is not shown by source or chain; project is left empty (explorer lead: its creator is the cited sender 0xff92fcd8).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
