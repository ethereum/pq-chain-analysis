---
id: contract-d0b19232-rotate-signer-before-migrating
format: 2
title: Spirits NFT owner must replace the mint signer before its key takes real code
status: candidate
severity: INFORMATIONAL
justification: Signed mints fail once the signer key's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd0b19232245859aba2fe7deb57b237c9b5d1188e'
  code: bytecode
  code_url: https://etherscan.io/address/0xd0b19232245859aba2fe7deb57b237c9b5d1188e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcc058da2c685535737eee762672ef813362c2cfe'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 78
impact: liveness
action: Replace the mint signer with setSignerAddress before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0xd0b19232245859aba2fe7deb57b237c9b5d1188e'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls precompile 0x01 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xd0b19232245859aba2fe7deb57b237c9b5d1188e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: signer
  call: '0xd0b19232245859aba2fe7deb57b237c9b5d1188e'
  fn: signerAddress()(address)
  is: '0x23782b865c27b04d94450f7144442f7481159b4a'
  says: the stored signer key
  for:
  - action
  - what
- id: signer-eoa
  nonce: '0x23782b865c27b04d94450f7144442f7481159b4a'
  is: 0
  says: the signer key has sent no transaction
  for:
  - notes
- id: sig-ok
  call: '0xd0b19232245859aba2fe7deb57b237c9b5d1188e'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x00257612000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a528d0222d87c4cba511ec63f18ee3c11f40f601da02f723ef28de03d8ed04c920b0d7a4174f862f7a2339c47341c97a9497366758f4715cb79b93022d319c011b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xd0b19232245859aba2fe7deb57b237c9b5d1188e':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000e': '0x0000000000000000000000000000000000000000000000000000000000004e20'
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x00000000000000000000000014791697260e4c9a71f18484c9f997b308e59325'
  is: 0x
  says: with the cap raised and a test key stored as signer, a mint signed by that key with ECDSA succeeds
  for:
  - evidence-1
  - justification
  - what
- id: sig-bad
  call: '0xd0b19232245859aba2fe7deb57b237c9b5d1188e'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x00257612000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a528d0222d87c4cba511ec63f18ee3c11f40f601da02f723ef28de03d8ed04c920b0d7a4174f862f7a2339c47341c97a9497366758f4715cb79b93022d319c011b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xd0b19232245859aba2fe7deb57b237c9b5d1188e':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000e': '0x0000000000000000000000000000000000000000000000000000000000004e20'
  reverts_with: Signature error
  says: with the cap raised, the same signature against the real stored signer is refused
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xd0b19232245859aba2fe7deb57b237c9b5d1188e'
  fn: totalSupply()(uint256)
  is: 10000
  says: 10,000 tokens are minted
  for:
  - evidence-2
  - what
- id: cap
  call: '0xd0b19232245859aba2fe7deb57b237c9b5d1188e'
  fn: maxMintSupply()(uint256)
  is: 10000
  says: the mint cap is 10,000
  for:
  - evidence-2
  - what
- id: closed
  call: '0xd0b19232245859aba2fe7deb57b237c9b5d1188e'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x00257612000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a528d0222d87c4cba511ec63f18ee3c11f40f601da02f723ef28de03d8ed04c920b0d7a4174f862f7a2339c47341c97a9497366758f4715cb79b93022d319c011b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Exceed total supply
  says: a signed mint reverts at the block because the cap is reached
  for:
  - evidence-2
  - what
- id: owner
  call: '0xd0b19232245859aba2fe7deb57b237c9b5d1188e'
  fn: owner()(address)
  is: '0xcc058da2c685535737eee762672ef813362c2cfe'
  says: the owner
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-live
  nonce: '0xcc058da2c685535737eee762672ef813362c2cfe'
  min: 38
  says: the owner is an account that has sent transactions
  for:
  - action
  - evidence-3
  - justification
  - what
- id: rotate
  call: '0xd0b19232245859aba2fe7deb57b237c9b5d1188e'
  from: '0xcc058da2c685535737eee762672ef813362c2cfe'
  data: '0x046dc1660000000000000000000000001111111111111111111111111111111111111111'
  is: 0x
  says: the owner can call setSignerAddress at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: rotate-guard
  call: '0xd0b19232245859aba2fe7deb57b237c9b5d1188e'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x046dc1660000000000000000000000001111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused
  for:
  - action
  - evidence-3
- id: setcap
  call: '0xd0b19232245859aba2fe7deb57b237c9b5d1188e'
  from: '0xcc058da2c685535737eee762672ef813362c2cfe'
  data: '0x7389fbb70000000000000000000000000000000000000000000000000000000000004e20'
  is: 0x
  says: the owner can raise the cap with setMaxMintSupply
  for:
  - evidence-3
  - what
- id: ownermint
  call: '0xd0b19232245859aba2fe7deb57b237c9b5d1188e'
  from: '0xcc058da2c685535737eee762672ef813362c2cfe'
  data: '0xb533731d000000000000000000000000cc058da2c685535737eee762672ef813362c2cfe'
  is: 0x
  says: the owner can mint without a signature even with the cap reached
  for:
  - evidence-3
  - what
- id: ownermint-guard
  call: '0xd0b19232245859aba2fe7deb57b237c9b5d1188e'
  from: '0x1111111111111111111111111111111111111111'
  data: '0xb533731d000000000000000000000000cc058da2c685535737eee762672ef813362c2cfe'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can call mintByOwner
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d0b19232, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''Minting is closed'' is wrong by rule 7; the live owner can raise the cap, so the card
    should say minting is dormant (paused at its 10,000 cap) until the owner raises it; title: setSignerAddress
    is owner-only, so the signer cannot rotate its own key; the title should say the owner must replace the mint
    signer before that key moves to real code (the card was edited after this answer)'
- who: reader-68, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Uncharted LandsX Spirits NFT, unverified: mints only with an ECDSA signature from one stored signer,
    with no ERC-1271 path; the owner replaces it with setSignerAddress. Candidate INFORMATIONAL PQ-17, dormant:
    10,000 of 10,000 minted; the live owner can raise the cap with setMaxMintSupply, after which a signed mint succeeds.
    whose open. Refuter objections resolved: what-2 now says dormant, not closed, and the title says the owner must
    replace the signer.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: ECDSA-only signed mint with no ERC-1271, dormant at the 10,000 cap which the live EOA owner can raise; the owner can swap the signer via setSignerAddress."
  claims: "6a7ab6f8cc0f8526d989f3f56820825030b2628fcdd8953ca9d6832b197ee936"
related: []
---

## What happens

Spirits NFTs are minted to callers holding a signature from one stored signer key, checked with ECDSA; if that key's account takes real code, its signatures stop counting. Minting is dormant: all 10,000 exist. The owner can raise the cap, swap the signer or mint unsigned.

## Evidence

- The [mint function](https://etherscan.io/address/0xd0b19232245859aba2fe7deb57b237c9b5d1188e#code) recovers the signer with ECDSA, rejects any other with "Signature error", and asks no ERC-1271.
- On the [contract](https://etherscan.io/address/0xd0b19232245859aba2fe7deb57b237c9b5d1188e#readContract), supply is 10,000 of a 10,000 cap, so a mint reverts with "Exceed total supply".
- The [owner](https://etherscan.io/address/0xcc058da2c685535737eee762672ef813362c2cfe) can call setSignerAddress, setMaxMintSupply and mintByOwner; others are refused.

## Reviewer notes

### Mechanism

Code unverified; read from the disassembly and checked by calls. mint (selector 0x00257612, bytes signature, uint256) requires totalSupply (slot 8) < maxMintSupply (slot 14), else 'Exceed total supply'; requires mintCount[caller] < 3; then hashes (this, caller, the uint, chainid) with the eth_sign prefix, recovers it through precompile 0x01 with all gas (OpenZeppelin ECDSA), compares with signerAddress (slot 13), else 'Signature error', and mints the next id to the caller. The only STATICCALL in the code is that recovery: no ERC-1271 call. setSignerAddress (slot 13), setMaxMintSupply (slot 14) and mintByOwner are onlyOwner; mintByOwner reads no cap. Owner is an EOA with 38 transactions; the signer key has no code and nonce 0 (presumed live: it only signs).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code has one STATICCALL (the recovery) and no 0x1626ba7e or 0x20c13b0b.
- Ruled out: a proxy or upgrade: the scaffold reads no proxy and upgradeable no.
- Ruled out: a closed path for good: the cap is reached, but setMaxMintSupply lets the live owner reopen it; an eth_call with the cap raised and a test signer installed mints.
- Ruled out: a rated issue: the recovery forwards all gas, and a signature is checked once, at mint; nothing another party holds is checked later.
- Ruled out: recent use of the signed path: the latest calls traced are setApprovalForAll and recover nothing; the recoveries on record are from February 2024.

### Questions

- Whose value is at stake: no check here shows what the contract holds beyond its ETH, or whether the closed mint serves users or the operator; which is it?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
