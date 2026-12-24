---
id: contract-b57f6832-7702-own-key-only
format: 2
title: This account's signed CTOC transfers stop if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works while the account keeps its delegation; real code would void its own key, and the logic has
  no other signer.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb57f683223058024259f09bc729bcfdc1ae391ad'
  code: verified
  code_url: https://etherscan.io/address/0x31c934f4db134d3110e963044836d7a89609b783#code
  copies: 1167
  family: '0xdb9aa48dd6bfb6cdbb3072f7c6dbca6c988d348fdbf8aaadac135d904f4aaabc'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the EIP-7702 delegation, or move the CTOC out, before giving this account real code; this logic accepts
  no other key.
evidence_level: source
checks:
- id: deleg
  code: '0xb57f683223058024259f09bc729bcfdc1ae391ad'
  is: delegation
  target: '0x31c934f4db134d3110e963044836d7a89609b783'
  says: the account holds an EIP-7702 delegation to CTOCDelegate
  for:
  - justification
  - what
  - whose
- id: ecdsa
  source: '0x31c934f4db134d3110e963044836d7a89609b783'
  file: src/CTOCDelegate.sol
  line: 104
  has: address signer = ecrecover(digest, v, r, s);
  says: executeTransfer recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: self
  source: '0x31c934f4db134d3110e963044836d7a89609b783'
  file: src/CTOCDelegate.sol
  lines:
  - 107
  - 108
  has: signer != address(this)
  says: the recovered signer must be the account the code runs at, else the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: xfer
  source: '0x31c934f4db134d3110e963044836d7a89609b783'
  file: src/CTOCDelegate.sol
  line: 115
  has: IERC20Minimal(token).transfer(to, amount);
  says: after the check, the account transfers the signed amount of the token
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x31c934f4db134d3110e963044836d7a89609b783'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 function
  for:
  - action
  - justification
  - what
- id: noexec
  selector: '0x31c934f4db134d3110e963044836d7a89609b783'
  fn: execute(address,uint256,bytes)
  absent: true
  says: the logic has no generic execute function
  for:
  - action
  - what
- id: bal
  call: '0xe6423de1f06e3f0af27d3ca776e9446ecbdc354b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb57f683223058024259f09bc729bcfdc1ae391ad'
  is: '207975100000000000000'
  says: the account holds 207.9751 CTOC
  for:
  - action
  - what
  - whose
- id: sym
  call: '0xe6423de1f06e3f0af27d3ca776e9446ecbdc354b'
  fn: symbol()(string)
  is: CTOC
  says: the token is CTOC
  for:
  - what
- id: tx
  tx: '0xee5cb7e6319a3755ab8f43b8023770187c3215e5b2d3b79915daed6749e63852'
  to: '0xb57f683223058024259f09bc729bcfdc1ae391ad'
  ok: true
  says: a relayer's type-4 transaction called executeTransfer on this account and succeeded
  for:
  - evidence-2
  - what
- id: used
  storage: '0xb57f683223058024259f09bc729bcfdc1ae391ad'
  slot: '0x0'
  is: 1
  says: 'the account''s transfer nonce is 1: one signed transfer has run'
  for:
  - evidence-2
- id: acctnonce
  nonce: '0xb57f683223058024259f09bc729bcfdc1ae391ad'
  is: 1
  says: the account has a nonce of 1
  for:
  - notes
- id: noeth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb57f683223058024259f09bc729bcfdc1ae391ad'
  is: '0'
  says: the account holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b57f6832, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account on CTOCDelegate: executeTransfer needs a raw ecrecover of the account itself;
    PQ-20 INFORMATIONAL. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The EIP-7702 account delegates to verified CTOCDelegate, whose executeTransfer moves its tokens only on a raw ecrecover of the account itself, with no ERC-1271 and no unsigned transfer, so taking the logic as real code would lock its 207.98 CTOC. PQ-20 INFORMATIONAL."
  claims: "b9f9bd0d959c01b747076adf523d36f9d99443a2fa467945142226ff6880fb0f"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (12 ok). The only change is impact, to liveness: value.usd is 0, and the account's token (207.9751 CTOC, by its balanceOf check) has no market the card shows, which the lead's ruling on #3895 rates liveness. The no-pool search is provenance in History and no claim rests on it. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "583b176118831aea4df71b266aca22bb0860840d69e7adb3878b67067fb8b9c5"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1,167, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "aa93e1aa7c91aefc3b94d5752d361e4162cc8db5806e77b6b4d28f9a6e999910"
related: []
---

## What happens

This account delegates to CTOCDelegate, which moves its tokens when a relayer submits a transfer signed by the account's own key. The delegation keeps working; if the account takes this logic as real code, its key stops counting and its 207.98 CTOC are locked.

## Evidence

- [executeTransfer](https://etherscan.io/address/0x31c934f4db134d3110e963044836d7a89609b783#code) recovers the signer with ecrecover and requires it to be the account itself, then transfers the token.
- A relayer [sent executeTransfer](https://etherscan.io/tx/0xee5cb7e6319a3755ab8f43b8023770187c3215e5b2d3b79915daed6749e63852) to this account, which moved 86 CTOC from it.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to CTOCDelegate (verified, solidity 0.8.28). executeTransfer (lines 73-116) checks the deadline, builds an EIP-712 digest over token, to, amount, the account's stored nonce (slot 0) and deadline with the account itself as verifying contract, recovers the signer with the ecrecover precompile (line 104) and reverts unless it equals address(this) (line 107). It then increments the nonce and calls token.transfer from the account (line 115). Anyone may submit the call; no owner, pause or stored key exists. The other entry points are receive() and the DOMAIN_SEPARATOR and nonce getters. At block 26,438,999 the account has a nonce of 1, holds no ETH and 207.9751 CTOC, and its stored transfer nonce is 1: one signed transfer ran, in a type-4 transaction from relayer 0xccbeeb191718ffdeec48aa9278c2979ff64449e9 at block 26,376,018 that also set the delegation.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,167 accounts delegate to this code.
- Ruled out: an ERC-1271 or second-key path: the logic has no isValidSignature and no generic execute; the only comparison is with address(this) (line 107).
- Ruled out: a signature checker library: none is used; the code calls ecrecover directly, so there is no ECDSA-before-ERC-1271 order to judge.
- Ruled out: a direct call doing the same act inside this logic (PQ-19, step 3): the logic exposes no unsigned transfer; while delegated, the key holder can still send token.transfer itself as an EOA, which real code would end (EIP-3607).
- Ruled out: a break with nobody migrating: the family's replay of another delegated account (tx 0x5696e579…, account 0xaf4fdd83…) succeeds under EIP-8151, using 95,703 gas against 95,503 today; no gas amount is fixed in the code.
- Ruled out: unused address: the account's code is the delegation and its transfer nonce is 1, so the signed path was used; the other 1,167 addresses running this code are separate accounts, each its own row.
- Ruled out: a fault usable today: signatures bind the stored nonce, the chain id and the account address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0, and the CTOC it holds has no Uniswap V2 or V3 pool against WETH at the block, so no market shows it is worth something; the lead's ruling on #3895 (#3895).
- 2026-12-24: copies 1,168 -> 1,167, every account on the delegate at block 26,438,999 (#3670).
