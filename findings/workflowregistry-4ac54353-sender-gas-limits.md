---
id: workflowregistry-4ac54353-sender-gas-limits
format: 2
title: WorkflowRegistry owner links sent with tight gas limits can run out of gas
status: candidate
severity: LOW
justification: A real link left 1,091 gas spare, under the 3,100 EIP-8151 adds; a re-estimated gas limit fixes it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ac54353fa4fa961afcc5ec4b118596d3305e7e5'
  name: WorkflowRegistry
  code: verified
  code_url: https://etherscan.io/address/0x4ac54353fa4fa961afcc5ec4b118596d3305e7e5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4044a864754760c37200e3a76d1953512ee18da8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Re-estimate the gas limit of linkOwner and unlinkOwner calls under EIP-8151 instead of reusing limits set
  before activation.
evidence_level: source
checks:
- id: link
  source: '0x4ac54353fa4fa961afcc5ec4b118596d3305e7e5'
  file: src/v0.8/workflow/v2/WorkflowRegistry.sol
  lines:
  - 659
  - 660
  has: function linkOwner(uint256 validityTimestamp, bytes32 proof, bytes calldata signature) external { canLinkOwner(msg.sender,
    validityTimestamp, proof, signature);
  says: linkOwner checks the caller's ownership proof through canLinkOwner
  for:
  - action
  - evidence-2
  - what
- id: match
  source: '0x4ac54353fa4fa961afcc5ec4b118596d3305e7e5'
  file: src/v0.8/workflow/v2/WorkflowRegistry.sol
  lines:
  - 646
  - 647
  has: address signer = _recoverSigner(uint8(LinkingRequestType.LINK_OWNER), owner, validityTimestamp, proof, signature);
    if (!s_allowedSigners.contains(signer)) {
  says: canLinkOwner recovers a signer and requires it to be an allowed signer
  for:
  - what
- id: unlink
  source: '0x4ac54353fa4fa961afcc5ec4b118596d3305e7e5'
  file: src/v0.8/workflow/v2/WorkflowRegistry.sol
  lines:
  - 723
  - 725
  has: _recoverSigner(uint8(LinkingRequestType.UNLINK_OWNER), owner, validityTimestamp, storedProof, signature);
    if (!s_allowedSigners.contains(signer)) {
  says: unlinkOwner recovers a signer and tests it against the same set
  for:
  - action
  - what
- id: recover
  source: '0x4ac54353fa4fa961afcc5ec4b118596d3305e7e5'
  file: src/v0.8/workflow/v2/WorkflowRegistry.sol
  line: 796
  has: ECDSA.tryRecover(prefixedMessageHash, signature);
  says: _recoverSigner recovers with OpenZeppelin ECDSA
  for:
  - evidence-2
  - what
- id: ozrec
  source: '0x4ac54353fa4fa961afcc5ec4b118596d3305e7e5'
  file: node_modules/@openzeppelin/contracts-5.1.0/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: OpenZeppelin's tryRecover calls the ecrecover precompile
  for:
  - evidence-2
  - what
- id: ecgas
  bytecode: '0x4ac54353fa4fa961afcc5ec4b118596d3305e7e5'
  has: 82805260015afa
  says: the recovery is a STATICCALL to address 1 with all remaining gas (GAS)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nsigners
  call: '0x4ac54353fa4fa961afcc5ec4b118596d3305e7e5'
  fn: totalAllowedSigners()(uint256)
  is: 2
  says: two allowed signers are set at the block, so the signed path is open
  for:
  - what
- id: signer1
  call: '0x4ac54353fa4fa961afcc5ec4b118596d3305e7e5'
  fn: isAllowedSigner(address)(bool)
  args:
  - '0xbba4c1d0efa8fca688b3a202df5b4768d67cb650'
  is: true
  says: 0xbba4…b650 is an allowed signer
  for:
  - notes
- id: signer2
  call: '0x4ac54353fa4fa961afcc5ec4b118596d3305e7e5'
  fn: isAllowedSigner(address)(bool)
  args:
  - '0x7eb7dc8181927ce68491920fbdd5c9c7377c8f27'
  is: true
  says: 0x7eb7…8f27 is an allowed signer
  for:
  - notes
- id: signer1code
  code: '0xbba4c1d0efa8fca688b3a202df5b4768d67cb650'
  is: empty
  says: the first allowed signer has no code
  for:
  - notes
- id: signer2code
  code: '0x7eb7dc8181927ce68491920fbdd5c9c7377c8f27'
  is: empty
  says: the second allowed signer has no code
  for:
  - notes
- id: tx
  tx: '0x7727b5e8e94c4bebdc058fe47ed7e09f92afa24f4e748e2ca69d44b4aec77a21'
  to: '0x4ac54353fa4fa961afcc5ec4b118596d3305e7e5'
  ok: true
  says: a real linkOwner call to this address with limit 129,019; it used 127,928 and succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sendcode
  code: '0x5b55aac532c71848507fbd0e1c3989ef3b9d9428'
  is: empty
  says: the sender of that transaction has no code
  for:
  - notes
- id: linked
  call: '0x4ac54353fa4fa961afcc5ec4b118596d3305e7e5'
  fn: isOwnerLinked(address)(bool)
  args:
  - '0x5b55aac532c71848507fbd0e1c3989ef3b9d9428'
  is: true
  says: the sender is a linked owner at the block
  for:
  - notes
- id: owner
  call: '0x4ac54353fa4fa961afcc5ec4b118596d3305e7e5'
  fn: owner()(address)
  is: '0x4044a864754760c37200e3a76d1953512ee18da8'
  says: the owner at the block
  for:
  - notes
- id: ownercode
  code: '0x4044a864754760c37200e3a76d1953512ee18da8'
  is: contract
  says: the owner is a contract
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for real code; a successful recovery costs 3,100 more cold, 200 warm
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-4ac54353, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: 0x4ac54353 is a WorkflowRegistry: real linkOwner tx 0x7727 had a 129,019 limit and used 127,928,
    1,091 spare, while EIP-8151 adds 3,100 for the cold recovered signer; the recovery gets all remaining gas and
    no amount is fixed, so a higher sender limit fixes it. PQ-18, LOW kept, candidate: no replay of 0x7727 is recorded.
    Its stored signer set is a separate notice. Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: checks settle it: linkOwner recovers via ECDSA with all remaining gas (no fixed gas), real tx left 1,091 of 129,019 spare, under the 3,100 EIP-8151 adds; two signers keep the path open; no duplicates"
  claims: "aeb07feda0c927d4589adb91dfcea3de162a0e3a91ac0f602d4c8053e7c8a181"
related: []
---

## What happens

WorkflowRegistry links and unlinks workflow owners on an ECDSA signature from an allowed signer, recovered with all remaining gas. A real link used 127,928 of its 129,019 gas limit; EIP-8151 adds 3,100 to recover an untouched signer, so a limit this tight runs out.

## Evidence

- A [real linkOwner call](https://etherscan.io/tx/0x7727b5e8e94c4bebdc058fe47ed7e09f92afa24f4e748e2ca69d44b4aec77a21) succeeded with 1,091 gas to spare, below the 3,100 EIP-8151 adds for an untouched signer.
- [linkOwner](https://etherscan.io/address/0x4ac54353fa4fa961afcc5ec4b118596d3305e7e5#code) recovers the signer with ECDSA and all remaining gas; no gas amount is fixed in the code.

## Reviewer notes

### Mechanism

linkOwner (WorkflowRegistry.sol line 659) calls canLinkOwner for msg.sender, which recovers the signer through _recoverSigner (line 646; ECDSA.tryRecover on line 796, OpenZeppelin's ecrecover on ECDSA.sol line 148) and requires it to be in s_allowedSigners (line 647); unlinkOwner does the same (lines 723-725). The only STATICCALL in the runtime code is to address 1 with GAS as its gas argument, so the code fixes no gas amount. Tx 0x7727b5e8e94c4bebdc058fe47ed7e09f92afa24f4e748e2ca69d44b4aec77a21 (block 26,418,068) is a direct linkOwner call from 0x5b55aac532c71848507fbd0e1c3989ef3b9d9428 (no code, linked at the block) with an empty access list; limit 129,019, used 127,928, so at most 1,091 spare. The signer it recovers is one of the two allowed signers, neither the sender nor the contract, so it is cold, and under EIP-8151 a successful cold recovery costs 3,100 more: the transaction as sent would run out of gas. A limit estimated after activation includes the extra cost.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in code: the one STATICCALL to address 1 passes GAS, so this is not a fixed-gas card.
- Ruled out: a bundled signed step: the transaction calls this address directly with linkOwner only; its sender has no code, and both allowed signers have no code at the block, so the failure would come from the gas limit alone.
- Ruled out: the copy 0x2b05c841811bcd8204ea44da33649bf79c4fd163 runs the same code with an empty signer set; the failing transactions call this address, not that one.
- Ruled out: a separate notice on this address: the allowed signers are a stored set that the owner (0x4044a864754760c37200e3a76d1953512ee18da8, a timelock contract) can replace with updateAllowedSigners; that is its own row, not folded in here.
- Ruled out: the old card's claim that the transaction was executed with more gas: no replay of it is in this dossier or in the study's published replay record, so nothing here cites one.

### Questions

- No replay of 0x7727b5e8e94c4bebdc058fe47ed7e09f92afa24f4e748e2ca69d44b4aec77a21 (block 26,418,068) is in this dossier or in studies/eip-8151-impact/results/replays.tsv, though the old card calls it executed. If the study holds its today, eip8151 and eip8151_more_gas runs, please add them; until then that it fails rests on 1,091 spare against 3,100 more, and that more gas fixes it rests on the code forwarding all gas.
- The review note names a second failing transaction 0x1f05c988…; its full hash is not in the registry, so it is not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
