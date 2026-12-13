---
id: checksstrategy-1aeea448-signed-shortcut-lost
format: 2
title: ChecksStrategy permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the gasless permit path; the direct approve call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1aeea448333843e6f0eec0ba9c8e87dc63f29f5d'
  name: ChecksStrategy
  code: bytecode
  code_url: https://etherscan.io/address/0x1aeea448333843e6f0eec0ba9c8e87dc63f29f5d#code
  proxy_of: '0xcfe697b9b593487c70d9352a065721ad6a74db32'
  copies: 3
  family: b76eee02b0ca3798deb8831d737595f5
  upgradeable: 'yes'
  admin: '0x8035f406e67feed6ffbe41bd5355ade4255893bd'
value:
  usd: 3
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Publish to holders: accounts that take real code lose permit and must call approve directly; EIP-7702 delegations
  keep working.'
evidence_level: bytecode
checks:
- id: name
  call: '0x1aeea448333843e6f0eec0ba9c8e87dc63f29f5d'
  fn: name()(string)
  is: ChecksStrategy
  says: the token answers as ChecksStrategy (CHKSTR)
  for:
  - evidence-2
  - name
  - what
- id: token-owner
  call: '0x1aeea448333843e6f0eec0ba9c8e87dc63f29f5d'
  fn: owner()(address)
  is: '0x8035f406e67feed6ffbe41bd5355ade4255893bd'
  says: the token has a set owner, an externally owned account, at the block
  for:
  - action
- id: permit-sel
  selector: '0xcfe697b9b593487c70d9352a065721ad6a74db32'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation dispatches a permit function
  for:
  - what
- id: approve-sel
  selector: '0xcfe697b9b593487c70d9352a065721ad6a74db32'
  fn: approve(address,uint256)
  says: the implementation dispatches a direct approve call beside it
  for:
  - action
  - justification
  - what
- id: permit-block
  bytecode: '0xcfe697b9b593487c70d9352a065721ad6a74db32'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c983528b60208401528a60408401528960608401528060808401528860a084015260c08320604e526042602c205f528760ff16602052866040528560605260208060805f60015afa8c3d511461141d5763ddafbaef5f526004601cfd
  says: the permit code hashes the standard permit struct, calls the ecrecover precompile and reverts with error
    0xddafbaef on a mismatch
  for:
  - evidence-1
  - justification
  - what
- id: permit-accepts
  call: '0x1aeea448333843e6f0eec0ba9c8e87dc63f29f5d'
  data: '0xd505accf0000000000000000000000004bd37183a30eef1160750df048880e43db3f4b95000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000ba43b7400000000000000000000000000000000000000000000000000000000000000001c56301550ceb43486e8a38ceba14e93b1bf3b4c5d4a633ede8a37a777668e924e12a09f7a96f19e6882ce7b0e4cb60a0ab05576d090c749c37af57d099c1c9d85'
  is: 0x
  says: a permit signed by the owner's own key succeeds at the block, from a caller unrelated to the owner
  for:
  - what
- id: permit-rejects
  call: '0x1aeea448333843e6f0eec0ba9c8e87dc63f29f5d'
  data: '0xd505accf0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000ba43b7400000000000000000000000000000000000000000000000000000000000000001c56301550ceb43486e8a38ceba14e93b1bf3b4c5d4a633ede8a37a777668e924e12a09f7a96f19e6882ce7b0e4cb60a0ab05576d090c749c37af57d099c1c9d85'
  reverts_with: '0xddafbaef'
  says: the same signature under another owner reverts with error 0xddafbaef
  for:
  - evidence-1
  - what
- id: erc1271-absent
  selector: '0xcfe697b9b593487c70d9352a065721ad6a74db32'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks an owner's contract through ERC-1271, in plain or shifted form
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1aeea448, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CHKSTR token (unverified code, no source anywhere): a holder sets an allowance by a signed permit
    or a direct approve; the permit recovers with the code''s only ecrecover call and compares with the permit''s
    owner argument, with no ERC-1271 selector or magic in the code. INFORMATIONAL PQ-19 notice, not LOW: a holder
    whose account takes real code loses only the gasless permit, and nothing locks. Executed evidence at the block:
    a permit signed by the owner''s key succeeds from an unrelated caller; the same signature under another owner
    reverts 0xddafbaef. The row''s family has two more addresses (0x98ebe7b3 named); the card covers this address
    alone and the copies are listed. Refuter agreed; no corrections.'
- who: "reader-48"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the permit handler makes the code's only recovery call, compares with the permit's owner argument and reverts 0xddafbaef otherwise, the executed checks show it working today and rejecting a foreign owner, and the direct approve path stays open"
  claims: "8fb96bddd643ff8770cf86de04ce8fc010d9362c99d02739c2af7aa5897a0b05"
related: []
---

## What happens

A holder sets an allowance by approve or with an offline signed permit. The permit recovers its signer with ecrecover and requires it to equal the permit's owner. A holder whose account takes real code loses the gasless permit; an EIP-7702 delegation keeps working and approve still works.

## Evidence

- The [permit code](https://etherscan.io/address/0x1aeea448333843e6f0eec0ba9c8e87dc63f29f5d#code) recovers with the precompile at 0x01 and reverts with error 0xddafbaef on a different owner.
- The [proxy](https://etherscan.io/address/0x1aeea448333843e6f0eec0ba9c8e87dc63f29f5d) answers as the token ChecksStrategy (CHKSTR).

## Reviewer notes

### Mechanism

The proxy 0x1aeea448…9f5d is an EIP-1967 clone of implementation 0xcfe697b9…db32 (10,069 bytes, unverified); the reads below are of that code at block 26,438,999. Its dispatcher routes permit (0xd505accf) to a handler that stores the standard permit typehash 0x6e71edae…26c9 with owner, spender, value, nonce and deadline, hashes the struct, and builds the digest as keccak256(0x1901, DOMAIN_SEPARATOR, structHash). The handler then makes the code's single call to the ecrecover precompile (0x01) with the digest and v, r, s from the calldata, and compares the result with the owner argument: on difference it reverts with the four-byte error 0xddafbaef; on match it stores the allowance and emits Approval. approve (0x095ea7b3) is dispatched beside it and needs no signature. The other external calls read balances and NFT owners (balanceOf, ownerOf), check proxiableUUID during an upgrade, or forward ETH; none verifies a signature. The ERC-1271 selector 0x1626ba7e appears nowhere in the code, in plain or shifted form, so an owner's contract is never asked. Run at the block: a permit signed by a fresh key for its own address succeeds from an unrelated caller; the same signature with owner 0x0000…0001 reverts with 0xddafbaef. State at the block: owner() is 0x8035f406…93bd, an externally owned account, supply is 1,000,000,000 CHKSTR, and the token had no calls in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 path for owners with code: the isValidSignature selector (0x1626ba7e) and its shifted compile (0x0b135d3f) appear nowhere in the implementation's code, and a permit for a wrong owner reverts instead of asking the owner's contract.
- Ruled out: A stored signer: a permit signed by a fresh key for its own address succeeds from an unrelated caller, so the recovered address is compared with the permit's owner argument, not with a stored value or the caller.
- Ruled out: The address as unused implementation code: it is an EIP-1967 proxy that answers as the token and holds 0.0016 ETH, so the row's address is in use as a token.
- Ruled out: A closed path: the permit path is live at the block - a simulated permit succeeds and sets an allowance.
- Ruled out: A second signature scheme beside ecrecover: the code's only call to the ecrecover precompile is the permit handler's; the other external calls read balances and owners, check proxiableUUID on upgrade, or move ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
