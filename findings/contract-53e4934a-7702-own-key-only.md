---
id: contract-53e4934a-7702-own-key-only
format: 2
title: Account's signed relay calls stop if it takes its delegate logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; keeping the EIP-7702 delegation keeps
  it working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x53e4934aa62b7dc1d57461aafda670a1483832e3'
  code: decompiled
  code_url: code/0xa2a03bebdfc090c12836afd038451a02cd4760913699d5468ae7c6efe34293d8.sol
  copies: 5
  family: '0xe913e06e56682657b55e92d753f0da020cf824f55a3f189915c532aaa9239285'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
evidence_level: bytecode
checks:
- id: deleg
  code: '0x53e4934aa62b7dc1d57461aafda670a1483832e3'
  is: delegation
  target: '0xd4a9a26864231ee413459487c80d07f9d7c57afe'
  says: the account's code is an EIP-7702 delegation to 0xd4a9a268
  for:
  - justification
  - what
- id: nonce
  nonce: '0x53e4934aa62b7dc1d57461aafda670a1483832e3'
  is: 1
  says: the account has sent one transaction
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x53e4934aa62b7dc1d57461aafda670a1483832e3'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: relaycmp
  bytecode: '0xd4a9a26864231ee413459487c80d07f9d7c57afe'
  has: 60019060a0016020604051602081039080840390855afa15801561253c573d5f803e3d5ffd5b5050604051601f1901519150506001600160a01b0381161580159061063e57506001600160a01b038116301494
  says: a recovery through precompile 1 with all gas, whose result must be nonzero and equal to the account's own
    address
  for:
  - evidence-1
  - justification
  - what
- id: erc1271cmp
  bytecode: '0xd4a9a26864231ee413459487c80d07f9d7c57afe'
  has: 855afa1580156105f6573d5f803e3d5ffd5b5050604051601f1901519150506001600160a01b0381161580159061062357506001600160a01b03811630145b610635576001600160e01b031961063e565b630b135d3f
  says: the signature reply returns the ERC-1271 magic value only when the recovered address is the account's own
  for:
  - evidence-1
  - what
- id: relaysel
  bytecode: '0xd4a9a26864231ee413459487c80d07f9d7c57afe'
  has: 63fc0eba29
  says: the delegate dispatches selector 0xfc0eba29, the relay function the account's relayed transactions call
  for:
  - evidence-2
  - justification
  - what
- id: erc1271sel
  selector: '0xd4a9a26864231ee413459487c80d07f9d7c57afe'
  fn: isValidSignature(bytes32,bytes)
  says: the delegate answers ERC-1271 isValidSignature
  for:
  - what
- id: relaytx
  tx: '0xf39ff99711e42f8ba01f0458a9867f51382455ba562189a5c3d775e2493eb78d'
  to: '0x53e4934aa62b7dc1d57461aafda670a1483832e3'
  ok: true
  says: a relayer's call to the account's relay function succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-53e4934a-7702, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The account''s code is an EIP-7702 delegation to 0xd4a9a268. Its relay function (selector 0xfc0eba29)
    recovers a signature with the ecrecover precompile, forwarding all gas, and accepts it only when the recovered
    address is nonzero and equals ADDRESS (bytecode near offset 9517). Its isValidSignature (0x1626ba7e) does the
    same and returns the magic value only for the account''s own key (near offset 1511). Other functions run only
    when the caller is the account itself. INFORMATIONAL PQ-20 (was LOW); a candidate on bytecode evidence, as the
    author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim passes its checks on the node: the account delegates to code that compares the recovered address only with ADDRESS, with a relay function and ERC-1271, and the cited tx is a third party's call to selector 0xfc0eba29. INFORMATIONAL PQ-20 with impact liveness fits the rules for an account that holds no ETH and has value.usd 0."
  claims: "b69d939307e982f39ae32e886d578ee064b175b3eacd46e2c5cead66963cbbdc"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegate's code recovers the signer and compares it with the account's own address. All 8 checks re-ran ok on the node at block 26,438,999."
  claims: "1bee16874f54d47cdc3bc75dbaf94a35a7a8030ee6481236d3e849f26a1b96eb"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 5, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "70c36fa8538d020baf4b163a4c4d50f8ac23669fa24615dbd17063578b96eab9"
related: []
---

## What happens

This account delegates to unverified logic whose relayed calls and signature replies count a signature only when it recovers to the account's own address. If the account takes this logic as real code, those signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- The [delegate's code](https://etherscan.io/address/0xd4a9a26864231ee413459487c80d07f9d7c57afe#code) recovers the signer and compares it with the account's own address.
- A [relayed call](https://etherscan.io/tx/0xf39ff99711e42f8ba01f0458a9867f51382455ba562189a5c3d775e2493eb78d) signed by this account succeeded.
- The [account](https://etherscan.io/address/0x53e4934aa62b7dc1d57461aafda670a1483832e3) holds no ETH at the block.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to 0xd4a9a268. Its relay function (selector 0xfc0eba29) recovers a signature with the ecrecover precompile, forwarding all gas, and accepts it only when the recovered address is nonzero and equals ADDRESS (bytecode near offset 9517). Its isValidSignature (0x1626ba7e) does the same and returns the magic value only for the account's own key (near offset 1511). Other functions run only when the caller is the account itself.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 accounts delegate to this code.
- Ruled out: A fixed gas amount for the recovery: both STATICCALLs to precompile 1 forward GAS.
- Ruled out: An ERC-1271 path for a signer with code: the logic compares the recovered address with its own address and asks no other contract.
- Ruled out: A replay failing under EIP-8151 alone: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 7 -> 5, every account on the delegate at block 26,438,999 (#3670); 1 left out, in another delegate's list.
