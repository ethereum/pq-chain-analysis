---
id: contract-65cc4909-fixed-signer
format: 2
title: OnChain Alpha trait updates stop if its signing key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, token holders lose the change to their token and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65cc4909c74c59ccaac127af1ad3173750dcff94'
  code: bytecode
  code_url: https://etherscan.io/address/0x65cc4909c74c59ccaac127af1ad3173750dcff94#code
  copies: 1
  admin: '0x923a9eae85e8c61083bd984285b72edf4113ba30'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the trait-signing key free of real code (an EIP-7702 delegation keeps working); a new key needs a new
  contract.
evidence_level: bytecode
checks:
- id: sig
  bytecode: '0x65cc4909c74c59ccaac127af1ad3173750dcff94'
  has: 7f000000000000000000000000923a9eae85e8c61083bd984285b72edf4113ba306001600160a01b0316816001600160a01b031614612ac957604051638baa579f60e01b
  says: the recovered address is compared with the constant 0x923a…ba30 and the call reverts with InvalidSignature()
    when it differs
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x65cc4909c74c59ccaac127af1ad3173750dcff94'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the signature is recovered by a STATICCALL to precompile 1 that passes all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  bytecode: '0x65cc4909c74c59ccaac127af1ad3173750dcff94'
  has: 631626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: owner
  call: '0x65cc4909c74c59ccaac127af1ad3173750dcff94'
  fn: owner()(address)
  is: '0x923a9eae85e8c61083bd984285b72edf4113ba30'
  says: the owner is the same address as the signing key
  for:
  - action
  - evidence-2
- id: signer-code
  code: '0x923a9eae85e8c61083bd984285b72edf4113ba30'
  is: empty
  says: the signing key's account has no code
  for:
  - action
  - evidence-2
- id: signer-nonce
  nonce: '0x923a9eae85e8c61083bd984285b72edf4113ba30'
  is: 76
  says: the signing key has sent 76 transactions
  for:
  - evidence-2
- id: nonce0
  call: '0x65cc4909c74c59ccaac127af1ad3173750dcff94'
  fn: getTokenNonce(uint256)(uint256)
  args:
  - 0
  is: 12
  says: token 0's signature nonce is 12
  for:
  - evidence-3
- id: nonce1
  call: '0x65cc4909c74c59ccaac127af1ad3173750dcff94'
  fn: getTokenNonce(uint256)(uint256)
  args:
  - 1
  is: 13
  says: token 1's signature nonce is 13
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x65cc4909c74c59ccaac127af1ad3173750dcff94'
  is: 0
  says: the contract holds no ETH
  for:
  - evidence-3
- id: uri
  call: '0x65cc4909c74c59ccaac127af1ad3173750dcff94'
  fn: contractURI()(string)
  is: data:application/json;base64,eyJuYW1lIjoiT25DaGFpbiBBbHBoYSIsImRlc2NyaXB0aW9uIjoiIiwiaW1hZ2UiOiIiLCJiYW5uZXIiOiIiLCJleHRlcm5hbF9saW5rIjoiZmxvb3JlZC5hcHAifQ==
  says: the contract's metadata names it OnChain Alpha
  for:
  - what
- id: "who-sends"
  tx: "0x087d24752e34dc30de1035da5a4a68f21c43ae43f5eb8d74a02696152045d6c5"
  to: "0x65cc4909c74c59ccaac127af1ad3173750dcff94"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-65cc4909, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified OnChain Alpha: signed trait updates accept only signer 0x923a...ba30, a constant in
    the bytecode that is also the live owner; a call signed by another key reverts with InvalidSignature, so the
    path is open; no upgrade path (its one DELEGATECALL serves its own multicall). Migration notice (PQ-17), INFORMATIONAL;
    holds 0 ETH. Two open questions (an owner-only direct trait setter, who relies on the tokens) keep it a candidate
    and whose empty. Refuter agreed; no corrections.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: sig+recover settle it: recovery must equal the code-fixed 0x923a\u2026ba30 else InvalidSignature; erc1271 absent; owner==signer, codeless \u2014 PQ-17 fixed key"
  claims: "15fae173fd735c2cf61a447f4c44c9528d84722af264c2e1117d3237aaa90ef5"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed trait updates compare the ecrecover result with the code-fixed signer 0x923a\u2026ba30 (also owner); no setter, no ERC-1271; owner-only setLinkedTraits does not replace a token's signed change."
  claims: "89a7f3d3f927c217c3b7a41a9ffa0c492eaf437cc7f533355846f7a83b0a2248"
related: []
---

## What happens

OnChain Alpha accepts signed updates to a token's traits when one key built into its code signed them. If that key's account takes real code, these signed updates stop working. Token holders cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x65cc4909c74c59ccaac127af1ad3173750dcff94#code) recovers the signer with ECDSA and reverts unless it is 0x923a…ba30, a value fixed in the code.
- The [signing key](https://etherscan.io/address/0x923a9eae85e8c61083bd984285b72edf4113ba30) is also the contract's owner, has no code, and has sent 76 transactions.
- [Tokens](https://etherscan.io/address/0x65cc4909c74c59ccaac127af1ad3173750dcff94#readContract) 0 and 1 carry signature nonces of 12 and 13; the contract holds no ETH.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and a decompiler. Five functions (selectors 0x82bd57a0, 0x4e58ef6c, 0x37127fed, 0x7138f55b, 0xc465d084) update a token's traits or layers. Each builds a digest of its arguments, the token's nonce, the chain id and the contract address, wraps it as an eth_sign message, recovers it with ECDSA.recover (a STATICCALL to precompile 1 with all remaining gas), and compares the result with an immutable (PUSH32 0x923a9eae85e8c61083bd984285b72edf4113ba30), reverting InvalidSignature() (0x8baa579f) otherwise. The decompiler shows the argument nonce must equal getTokenNonce(tokenId), which then increments. The immutable is the same address as owner(). The contract is not a proxy; its only DELEGATECALL serves a multicall. Amended text: token holders need the key's signature and lose the change to their token when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery STATICCALL passes GAS, all remaining gas, so nothing fails with nobody migrating.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b appears in the code.
- Ruled out: an upgrade or key setter: the signer is a PUSH32 immutable, there is no SELFDESTRUCT, and the decompiler reads the only DELEGATECALL as a multicall into the contract itself.
- Ruled out: not affected because the owner is the signer: the owner-only 0xb4568066 is setLinkedTraits((uint256[],uint256[])[]) in the public signature list. It links trait numbers for the whole collection; it takes no token's nonce and emits none of the token-change events. So it is no substitute for a signed change, and holders depend on the signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.
- 2026-12-28: census reading: the owner-only 0xb4568066 was read; it does not replace the signed change (#6059).
