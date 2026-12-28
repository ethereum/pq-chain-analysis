---
id: smartaccountproxy-3a628fee-signer-upgrade-only
format: 2
title: Smart wallet locks its funds if its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; only listed bundlers can send its operations.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x3a628fee9b1f0649539c758016d9d0cd759e9cc6"
  name: "SmartAccountProxy"
  project:
  label:
  code: decompiled
  code_url: code/9d16ca26c8b110551db3036546afd221fc09f43c938bf02c122fb4a13744c20f.sol
  proxy_of: '0xedff28d0ba83597bb79ad6aaf933e4b04b4ad31b'
  copies: 1
  family:
  upgradeable: 'yes'
  admin: '0xdba541a997fcf9698c52ac183ffeb0f15acbd9f3'
value:
  usd: 163
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Move the funds out, or upgrade the wallet to logic with another key, before the owner's account takes real code.
evidence_level: onchain
unfixed: no-vouch
checks:
- id: slot0
  storage: '0x3a628fee9b1f0649539c758016d9d0cd759e9cc6'
  slot: '0x0'
  is: '0x000000000000000000000000edff28d0ba83597bb79ad6aaf933e4b04b4ad31b'
  says: the proxy runs the wallet logic at 0xedff28d0
  for:
  - proxy_of
  - upgradeable
- id: owner
  call: '0x3a628fee9b1f0649539c758016d9d0cd759e9cc6'
  fn: getOwner()(address)
  is: '0xdba541a997fcf9698c52ac183ffeb0f15acbd9f3'
  says: the wallet's stored owner
  for:
  - what
  - admin
  - whose
- id: owner-eoa
  code: '0xdba541a997fcf9698c52ac183ffeb0f15acbd9f3'
  is: empty
  says: the owner account has no code at the block
  for:
  - justification
  - whose
- id: test-owner
  call: '0x3a628fee9b1f0649539c758016d9d0cd759e9cc6'
  data: '0x0825d1fc00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003a628fee9b1f0649539c758016d9d0cd759e9cc6000000000000000000000000000000000000000000000000000000000000000d000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006201000000000000000000000000000000000000000000000000000000000000000042fcb0dd10f5b13d8018f96d691c02a758e2721aa950d316507b23e7a12ec4fa5351408394f427e7d789e92adeafbab059b020a283f2b1120d48f11ed7c94b011b000000000000000000000000000000000000000000000000000000000000'
  from: '0xa108ece2923fac15d5987f6b9010edf4bdf67da5'
  override:
    '0x3a628fee9b1f0649539c758016d9d0cd759e9cc6':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: an operation signed by a test key passes once that key's address is the stored owner
  for:
  - what
  - evidence-1
- id: real-owner
  call: '0x3a628fee9b1f0649539c758016d9d0cd759e9cc6'
  data: '0x0825d1fc00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003a628fee9b1f0649539c758016d9d0cd759e9cc6000000000000000000000000000000000000000000000000000000000000000d000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006201000000000000000000000000000000000000000000000000000000000000000042fcb0dd10f5b13d8018f96d691c02a758e2721aa950d316507b23e7a12ec4fa5351408394f427e7d789e92adeafbab059b020a283f2b1120d48f11ed7c94b011b000000000000000000000000000000000000000000000000000000000000'
  from: '0xa108ece2923fac15d5987f6b9010edf4bdf67da5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same operation fails with the real owner stored, so the ECDSA key in slot 2 decides
  for:
  - what
  - evidence-1
- id: direct
  call: '0x3a628fee9b1f0649539c758016d9d0cd759e9cc6'
  data: '0x70641a22000000000000000000000000dba541a997fcf9698c52ac183ffeb0f15acbd9f3000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xdba541a997fcf9698c52ac183ffeb0f15acbd9f3'
  reverts_with: Not from entrypoint
  says: the owner cannot move funds by a direct call; only the entry point can
  for:
  - what
  - evidence-1
- id: upgrade-owner
  call: '0x3a628fee9b1f0649539c758016d9d0cd759e9cc6'
  data: '0x06c4bacc000000000000000000000000edff28d0ba83597bb79ad6aaf933e4b04b4ad31b'
  from: '0xdba541a997fcf9698c52ac183ffeb0f15acbd9f3'
  reverts_with: GS031
  says: the owner cannot replace the logic directly; only the wallet itself can, in a signed operation
  for:
  - action
  - upgradeable
  - justification
- id: upgrade-self
  call: '0x3a628fee9b1f0649539c758016d9d0cd759e9cc6'
  data: '0x06c4bacc000000000000000000000000edff28d0ba83597bb79ad6aaf933e4b04b4ad31b'
  from: '0x3a628fee9b1f0649539c758016d9d0cd759e9cc6'
  is: 0x
  says: the wallet itself can replace its logic
  for:
  - action
  - upgradeable
- id: nomodule
  storage: '0x3a628fee9b1f0649539c758016d9d0cd759e9cc6'
  slot: '0xcc69885fda6bcc1a4ace058b4a62bf5e179ea78fd58a1ccd71c22cc9b688792f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'modules[0x1] points back to the sentinel: no module is enabled'
  for:
  - what
- id: entrypoint
  call: '0x3a628fee9b1f0649539c758016d9d0cd759e9cc6'
  fn: EntryPoint()(address)
  is: '0xa108ece2923fac15d5987f6b9010edf4bdf67da5'
  says: the wallet trusts the entry point 0xa108ece2
  for:
  - what
  - evidence-2
- id: handleops-code
  call: '0xa108ece2923fac15d5987f6b9010edf4bdf67da5'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  reverts_with: called by illegal bundler
  says: the entry point refuses a bundle from a caller with code (Multicall3)
  for:
  - evidence-2
  - justification
- id: handleops-owner
  call: '0xa108ece2923fac15d5987f6b9010edf4bdf67da5'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xdba541a997fcf9698c52ac183ffeb0f15acbd9f3'
  reverts_with: called by illegal bundler
  says: it refuses the owner too, so the owner cannot bundle its own operation
  for:
  - what
  - evidence-2
  - justification
- id: unrestricted
  call: '0xa108ece2923fac15d5987f6b9010edf4bdf67da5'
  fn: unrestrictedBundler()(bool)
  is: false
  says: the entry point is not open to every bundler
  for:
  - evidence-2
  - justification
- id: owner-not-listed
  call: '0xa108ece2923fac15d5987f6b9010edf4bdf67da5'
  fn: officialBundlerWhiteList(address)(bool)
  args:
  - '0xdba541a997fcf9698c52ac183ffeb0f15acbd9f3'
  is: false
  says: the owner is not on the bundler list
  for:
  - justification
- id: list-closed
  call: '0xa108ece2923fac15d5987f6b9010edf4bdf67da5'
  data: '0x8d1e8f12000000000000000000000000dba541a997fcf9698c52ac183ffeb0f15acbd9f30000000000000000000000000000000000000000000000000000000000000001'
  from: '0xdba541a997fcf9698c52ac183ffeb0f15acbd9f3'
  reverts_with: 'Ownable: caller is not the owner'
  says: the wallet's owner cannot add itself to the list
  for:
  - justification
- id: ep-owner
  call: '0xa108ece2923fac15d5987f6b9010edf4bdf67da5'
  fn: owner()(address)
  is: '0x794b93902449c524c3158f9e101204ecb2057f2e'
  says: another account controls the list
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3a628fee9b1f0649539c758016d9d0cd759e9cc6'
  is: '96137588383979402'
  says: the wallet holds about 0.096 ETH
  for:
  - what
  - whose
- id: used
  tx: '0xccacf85152f688ea58c4ae850ac08399eeac2af5507a424581e3191034fa11ed'
  to: '0xa108ece2923fac15d5987f6b9010edf4bdf67da5'
  ok: true
  says: an operation of this wallet went through the entry point 0xa108ece2
  for:
  - evidence-2
- id: exception-listed
  call: '0xa108ece2923fac15d5987f6b9010edf4bdf67da5'
  fn: officialBundlerWhiteList(address)(bool)
  args:
  - '0x794b93902449c524c3158f9e101204ecb2057f2e'
  is: true
  says: "the entry point's owner, who also owns the wallet 0xc04a4e5b, is a listed bundler"
  for:
  - notes
- id: exception-owner
  call: '0xc04a4e5b4b481edd2cb189e1ec58ef2cd7b1910c'
  fn: getOwner()(address)
  is: '0x794b93902449c524c3158f9e101204ecb2057f2e'
  says: that wallet's stored owner
  for:
  - notes
- id: exception-coded
  call: '0xa108ece2923fac15d5987f6b9010edf4bdf67da5'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x794b93902449c524c3158f9e101204ecb2057f2e'
  override:
    '0x794b93902449c524c3158f9e101204ecb2057f2e':
      code: '0x6001'
  is: 0x
  says: a listed bundler's bundle passes even once it has code, so a listed owner could vouch and send its own
  for:
  - notes
sources:
- who: "skylenet:T-01a2a719-b356-700f-aeee-983daf09e444, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 21 wallets read: 20 match this card. One owner is a listed bundler, whose bundle passes even with code; the notes now say so. Logic's source read on Routescan."
  claims: "d4262396a52e18fe99c97f425855d40d677aea7a5cde173dfacfb1bf549be338"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: every check re-ran; the owner is not a listed bundler and can't list itself, so it could not vouch. Only the code link changed, to the wallet logic's decompiled code."
  claims: "021cb1816424a2a415fdd57edd6600d78d11f01895976940ec9a64e79e20c615"
related: []
---

## What happens

This smart wallet runs an operation only when ECDSA recovers its stored owner, and only through its entry point, which takes bundles only from listed bundlers. The owner is not listed and cannot add itself. If the owner's account takes real code, it cannot run first to vouch, and the ETH stays.

## Evidence

- The [wallet](https://etherscan.io/address/0x3a628fee9b1f0649539c758016d9d0cd759e9cc6) passes an operation only when its stored owner's key signed it, and refuses a direct call from the owner.
- Its [entry point](https://etherscan.io/address/0xa108ece2923fac15d5987f6b9010edf4bdf67da5) refuses a bundle from the owner and from a caller with code: only listed bundlers may send one.

## Reviewer notes

### Mechanism

A SmartAccountProxy runs SmartAccount at 0xedff28d0, whose source Routescan publishes: the code of the verified 0x3dbeb76d with another entry point. validateUserOp recovers the signature with ECDSA and compares it with the owner in slot 2; execution answers only the entry point; updateImplement and module setters answer only the wallet itself. The entry point 0xa108ece2 has the bundler list of the verified 0xdc531981: a caller that is not listed is refused unless unrestrictedBundler is set and the caller is tx.origin. Under the amended EIP-8151 the owner's code would have to vouch first, in a transaction only a listed bundler sends.

### Checks

- validateUserOp run from the entry point at block 26,690,000, with test key 0xf39f…2266 written to slot 2 and with the real owner.
- Copies: XATU's logs name 21 senders on this entry point up to block 26,690,000, all running 0xedff28d0. Twenty, with 0.303 ETH, are in this card's position: an ECDSA owner that is not a listed bundler, and no module. The other, 0xc04a4e5b (0.0999 ETH), is not: its owner 0x794b9390 owns the entry point and is listed, and the entry point still takes its bundle once it has code.
- Ruled out: an enabled module, a direct call or a direct upgrade by the owner.

- eth_getCode at block 26,690,000: 850 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,690,000: no answer
- Sourcify for 0x3a628fee9b1f0649539c758016d9d0cd759e9cc6: verified, name SmartAccountProxy
- value at block 26,690,000: 0.10 ETH + 1 priced token = $163

### History

- 2026-12-24: found among the accounts of the entry points that refuse a caller with code (#5074).
- 2026-12-24: confirmed by a second reader (#5093), who read all 21 wallets on the entry point: 20 match this card, one owner is a listed bundler.
- 2026-12-25: code linked as decompiled, because the merge gate reaches no site that shows this source. The checks are unchanged.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.

