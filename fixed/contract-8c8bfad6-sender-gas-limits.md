---
id: contract-8c8bfad6-sender-gas-limits
format: 2
title: BananaRewardClaim claims sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: The sender sets the gas limit; a real claim with 1,813 gas to spare runs out of gas under EIP-8151.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c8bfad618df72fbdb0c1e569c4db0405271b262'
  code: bytecode
  code_url: https://etherscan.io/address/0x8c8bfad618df72fbdb0c1e569c4db0405271b262#code
  proxy_of: '0xd32d1c70d3e57d2a3dff6538e721e6be2b514a4d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7bb145875bcbcc78c3d91aac3758b4f245a2b93b'
value:
  usd: 15205
  basis: held
activity: {}
impact: liveness
action: Re-estimate claim gas limits after EIP-8151 activates, in whatever builds claim transactions for claimants.
evidence_level: bytecode
checks:
- id: domain
  call: '0x8c8bfad618df72fbdb0c1e569c4db0405271b262'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - BananaRewardClaim
  - '1'
  - '1'
  - '0x8c8bfad618df72fbdb0c1e569c4db0405271b262'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the proxy's EIP-712 domain name is BananaRewardClaim
  for:
  - what
- id: impl
  storage: '0x8c8bfad618df72fbdb0c1e569c4db0405271b262'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d32d1c70d3e57d2a3dff6538e721e6be2b514a4d'
  says: the proxy runs the code at 0xd32d1c70...4a4d
  for:
  - what
- id: sel
  bytecode: '0xd32d1c70d3e57d2a3dff6538e721e6be2b514a4d'
  has: 63c734ea44
  says: the implementation dispatches claim 0xc734ea44
  for:
  - evidence-1
  - what
- id: rec
  bytecode: '0xd32d1c70d3e57d2a3dff6538e721e6be2b514a4d'
  has: 606082015282805260015afa
  says: the implementation calls the ecrecover precompile (address 1) with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0xd32d1c70d3e57d2a3dff6538e721e6be2b514a4d'
  has: 636c61696d3a2062616420736967
  says: 'a claim reverts ''claim: bad sig'' when the signature does not match'
  for:
  - evidence-1
  - what
- id: auth
  call: '0x8c8bfad618df72fbdb0c1e569c4db0405271b262'
  fn: authority()(address)
  is: '0x777a38ea0c05124cc39dd03f1a268c27646d7c6e'
  says: the stored authority is 0x777a38ea...7c6e
  for:
  - what
- id: auth-code
  code: '0x777a38ea0c05124cc39dd03f1a268c27646d7c6e'
  is: empty
  says: the authority's account has no code
  for:
  - what
- id: auth-before
  call: '0x8c8bfad618df72fbdb0c1e569c4db0405271b262'
  fn: authority()(address)
  at: 26371177
  is: '0x777a38ea0c05124cc39dd03f1a268c27646d7c6e'
  says: the same authority was stored the block before the tight claim
  for:
  - what
- id: tx
  tx: '0xc2fa5341331ae79c451a0f39c3ae7327f292db82bd6fdead206a19ff40a16f59'
  to: '0x8c8bfad618df72fbdb0c1e569c4db0405271b262'
  ok: true
  says: a real claim, limit 286,916, gasUsed 254,633, succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender-code
  code: '0xbfe793082533e2b2af54e08cdb35f830310b3a08'
  is: empty
  says: 'the sender has no code: it set its own gas limit'
  for:
  - action
  - evidence-2
  - justification
- id: call-before
  call: '0x8c8bfad618df72fbdb0c1e569c4db0405271b262'
  data: '0xc734ea440000000000000000000000000000000000000000000000000000000000000005194a3f762f696e4fbf80e6b8c3a6f4074e8f6faad799bc993c95ff1ebcfce9f2000000000000000000000000bfe793082533e2b2af54e08cdb35f830310b3a08000000000000000000000000000000000000000000000000000000000cc91e25000000000000000000000000000000000000000000000003cbaa69afd005fb9c000000000000000000000000000000000000000000000000000000006af0a8720d573d5ef07788f697bc57940599962aedcd10df664f0cc2bf454ccedf5f1eba000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000041011f3701082cc7be04d43066d31c13e5d43a99ae0ab56f1faf53aafaee771d9d268c7c3b2934c1c611e322e87d5f0ab7e925d14dff7919b8cd7e081478ea51201c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xbfe793082533e2b2af54e08cdb35f830310b3a08'
  at: 26371177
  is: 0x
  says: the same claim from the same sender succeeds as a call at block 26,371,177
  for:
  - action
  - justification
  - what
- id: later
  tx: '0x4823fb24dbb5bf0ddf316dff75659a64bf3b45c7a573895c77631df45624abde'
  to: '0x8c8bfad618df72fbdb0c1e569c4db0405271b262'
  ok: true
  says: a claim to the proxy succeeded at block 26,537,456
  for:
  - evidence-3
- id: later-log
  logs: '0x8c8bfad618df72fbdb0c1e569c4db0405271b262'
  topic: '0x1e3f750e9a9c96fb770eb8ebb2985eb4fff296875d280e99f1e49cdc77126cca'
  from: 26537000
  to: 26538999
  min: 1
  says: the proxy emitted a claim event between blocks 26,537,000 and 26,538,999
  for:
  - evidence-3
- id: paused-now
  call: '0x8c8bfad618df72fbdb0c1e569c4db0405271b262'
  fn: paused()(bool)
  at: 26538999
  is: false
  says: claims are not paused at block 26,538,999
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8c8bfad6, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Row added in this review: unverified BananaRewardClaim proxy (impl 0xd32d...4a4d): claims recover
    the stored authority 0x777a...7c6e (cold, +3,100) with no fixed gas; claim 0xc2fa5341 (limit 286,916; smallest
    passing 285,103 by author''s and refuter''s eth_call bisects; 1,813 spare) fails under EIP-8151. Claims continue,
    not paused. LOW PQ-18, liveness, whose not set, candidate (no replay). Refuter agreed with no objection.'
related: []
---

## What happens

BananaRewardClaim pays a claim when its signature recovers, by ecrecover, to the stored authority; the code fixes no gas amount for the recovery. A real claim left 1,813 gas to spare at its sender's limit, less than the 3,100 a cold recovery adds under EIP-8151; no replay of it exists.

## Evidence

- [The implementation](https://etherscan.io/address/0xd32d1c70d3e57d2a3dff6538e721e6be2b514a4d#code) recovers claim signatures by a call to the ecrecover precompile given all but 1/64 of the remaining gas.
- [A real claim](https://etherscan.io/tx/0xc2fa5341331ae79c451a0f39c3ae7327f292db82bd6fdead206a19ff40a16f59) set a 286,916 gas limit and used 254,633 after refunds.
- [A later claim](https://etherscan.io/tx/0x4823fb24dbb5bf0ddf316dff75659a64bf3b45c7a573895c77631df45624abde) succeeded at block 26,537,456; claims are not paused at block 26,538,999.

## Reviewer notes

### Mechanism

Unverified; read from bytecode. TransparentUpgradeableProxy 0x8c8bfad6...b262 (ProxyAdmin 0x7bb14587...b93b, owned by EOA 0x99004dc7...8669, also owner()) runs 0xd32d1c70...4a4d; eip712Domain() names it BananaRewardClaim. Claim 0xc734ea44 checks a replay nonce, recovers the signature with OpenZeppelin's ECDSA (STATICCALL to address 1 given GAS, bytes 60015afa) and requires the stored authority 0x777a38ea...7c6e (no code), else 'claim: bad sig'; it then swaps USDC through the V2 router for BANANA and pays the recipient. The only code-size reads are SafeERC20's on token addresses (error 0x5274afe7), so the authority is cold at its recovery: +3,100 under EIP-8151. Tx 0xc2fa5341...6f59 (block 26,371,178) from 0xbfe79308...3a08, the recipient itself (no code): limit 286,916, gasUsed 254,633 after refunds. The same input as an eth_call from that sender at block 26,371,177 succeeds with gas 285,103 and reverts with 285,102 (author's bisect, confirmed twice; gas is not a check field, so not re-runnable): 1,813 spare, under 3,100. The dossier holds no replay; the failure and the fix rest on the bisect and on the recovery having no fixed gas amount.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery is a STATICCALL to address 1 given all but 1/64 of the remaining gas (bytes 60015afa after GAS).
- Ruled out: a warm authority (+200 only): the authority is not in the access list and the code reads no account's code but token addresses' (SafeERC20) before the recovery.
- Ruled out: a path closed for good: claims are not paused at block 26,538,999 and a claim succeeded at block 26,537,456.
- Ruled out: the sibling proxy 0xc22c479a54925608cc8cd60fbf69510df31aef26 (same claim code): removed from this issue; this tight claim was sent here.
- Ruled out: the stored authority's migration notice (setAuthority by the owner): a separate issue, as filed for the sibling (c22c479a-rotate-signer-before-migrating); not folded here.

### Questions

- Replay 0xc2fa5341331ae79c451a0f39c3ae7327f292db82bd6fdead206a19ff40a16f59 under eip8151 and eip8151_more_gas: the dossier holds no replay of it, so the failure and the fix rest on the eth_call bisect and on the code fixing no gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
