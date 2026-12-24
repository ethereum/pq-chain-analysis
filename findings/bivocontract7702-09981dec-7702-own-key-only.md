---
id: bivocontract7702-09981dec-7702-own-key-only
format: 2
title: BivoContract7702 account's signed batches stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09981dec379af9af12c7738f50875c821c4b4b71'
  name: BivoContract7702
  code: verified
  code_url: https://etherscan.io/address/0xfb77826eb7964cbeb6f1da9c0857da3d5f6dfe1e#code
  copies: 5
  family: '0x00211f31be4674e5d01116ce088c94ce795c90ccc49d6fafd88e1bbde50c658e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0x09981dec379af9af12c7738f50875c821c4b4b71'
  is: delegation
  target: '0xfb77826eb7964cbeb6f1da9c0857da3d5f6dfe1e'
  says: the account's code is an EIP-7702 delegation to 0xfb77826e
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x09981dec379af9af12c7738f50875c821c4b4b71'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x09981dec379af9af12c7738f50875c821c4b4b71'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x09981dec379af9af12c7738f50875c821c4b4b71'
  is: '0'
  says: the account holds no USDC
  for:
  - evidence-3
  - what
- id: name
  source: '0xfb77826eb7964cbeb6f1da9c0857da3d5f6dfe1e'
  file: src/BivoContract7702.sol
  line: 47
  has: contract BivoContract7702 is ERC7739, SignerEIP7702, ReentrancyGuardTransient {
  says: the verified logic is BivoContract7702
  for:
  - name
  - what
- id: sig
  source: '0xfb77826eb7964cbeb6f1da9c0857da3d5f6dfe1e'
  file: src/BivoContract7702.sol
  line: 122
  has: if (!_rawSignatureValidation(digest, signature)) revert InvalidSignature();
  says: the signed execute reverts unless the batch signature validates
  for:
  - evidence-1
  - what
- id: rec
  source: '0xfb77826eb7964cbeb6f1da9c0857da3d5f6dfe1e'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/signers/SignerEIP7702.sol
  line: 22
  has: ECDSA.tryRecoverCalldata(hash, signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: own
  source: '0xfb77826eb7964cbeb6f1da9c0857da3d5f6dfe1e'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/signers/SignerEIP7702.sol
  line: 23
  has: return address(this) == recovered && err == ECDSA.RecoverError.NoError;
  says: the recovered signer must be the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0xfb77826eb7964cbeb6f1da9c0857da3d5f6dfe1e'
  file: src/BivoContract7702.sol
  line: 138
  has: if (msg.sender != address(this)) revert Unauthorized(msg.sender);
  says: the unsigned batch runs only when the account calls itself
  for:
  - action
  - what
- id: used
  tx: '0xc8dd6c9928ab58f9b4ce8bf92ac9d68aac73cec7b78d24cb1b6f05e5e966a484'
  to: '0x09981dec379af9af12c7738f50875c821c4b4b71'
  ok: true
  says: a sponsor's transaction to this account succeeded
  for:
  - evidence-2
- id: batch
  logs: '0x09981dec379af9af12c7738f50875c821c4b4b71'
  topic: '0xd5acd4c41698e6a8df10253c094b270db40a0b7925122635c5632cde2f387bdc'
  from: 26170961
  to: 26170961
  count: 1
  says: this account ran one batch (BatchExecuted) in that transaction's block
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-09981dec, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An account delegated by EIP-7702 to BivoContract7702 (0xfb77826e): a sponsor runs its batch,
    or ERC-1271 answers, only with an ECDSA signature recovering the account itself; otherwise only the account
    calling itself. If it took this logic as real code its batches would stop and it could not send; the delegation
    keeps working: a migration notice (PQ-20), re-rated from the old LOW to INFORMATIONAL, impact liveness since
    it holds no ETH or USDC at the block. Its one use in 90 days set the delegation and ran a relayed batch. Another
    account on this logic, 0x6ca2b011 (holds ETH), gets a row added from this one. The refuter agreed. Read by the
    reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed execute (BivoContract7702.sol:122) accepts only address(this) via SignerEIP7702:23; the unsigned path needs a self-call (:138); the cited tx is a sponsor's call to the signed execute."
  claims: "70a4c8782ec51385e8e34d028125ed937857cb7a37440ac974566dbe1d6ab83f"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 5, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "59141bb54e37945189d731994bc5e0cce8ec785866de8caaf7d0ec877d8306af"
related: []
---

## What happens

This account runs BivoContract7702 through an EIP-7702 delegation, which keeps working. A sponsor runs its batch only with an ECDSA signature recovering the account itself; else the account calls itself. As real code its key would recover nothing and it could not send. It holds no ETH or USDC now.

## Evidence

- The [verified logic](https://etherscan.io/address/0xfb77826eb7964cbeb6f1da9c0857da3d5f6dfe1e#code) runs a signed batch only when ECDSA recovers the account's own address.
- A sponsor [relayed a batch](https://etherscan.io/tx/0xc8dd6c9928ab58f9b4ce8bf92ac9d68aac73cec7b78d24cb1b6f05e5e966a484) this account signed, and it ran through the signed path.
- The [account](https://etherscan.io/address/0x09981dec379af9af12c7738f50875c821c4b4b71) delegates to this logic, has nonce 1 and holds no ETH or USDC.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 1) whose code is the EIP-7702 indicator to BivoContract7702 0xfb77826eb7964cbeb6f1da9c0857da3d5f6dfe1e (verified). execute(calls, deadline, signature) (lines 111-131) builds the EIP-712 batch digest and reverts unless _rawSignatureValidation passes (line 122); that is OpenZeppelin SignerEIP7702, which recovers with ECDSA and accepts only address(this) (SignerEIP7702.sol lines 22-23). execute(calls) without a signature requires msg.sender == address(this) (line 138). isValidSignature (ERC-7739) goes through the same _rawSignatureValidation, so it also answers only for the account's own key. No owner, stored key or module exists. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending, so its batches stop; it holds no ETH or USDC at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 accounts delegate to this code.
- Ruled out: an ERC-1271 or other key path: isValidSignature exists (ERC-7739) but validates through the same own-key check (draft-ERC7739.sol lines 38-54); there is no stored signer.
- Ruled out: breaks-by-itself: OpenZeppelin ECDSA calls Solidity's ecrecover (ECDSA.sol line 190), which forwards all gas; no fixed gas.
- Ruled out: unused: one transaction in the last 90 days (block 26,170,961) set the delegation and ran a signed batch relayed by 0x857b5437...; the account holds no ETH or USDC at the block, so impact is liveness, not funds-locked.
- Ruled out: other copies of this logic (the study's family counts 6 addresses; 0x6ca2b011... delegates to it and holds about 0.004 ETH) are their own rows, not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 6 -> 5, every account on the delegate at block 26,438,999 (#3670).
