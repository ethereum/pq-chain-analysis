---
id: contract-25ab3efd-signature-rechecked
format: 2
title: Meson liquidity providers can lose a claim if the user migrates mid-swap
status: confirmed
severity: LOW
justification: A provider pays first, then claims here on the user's ECDSA release; the live owner can fix it by upgrade.
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-13
block: 26620000
contract:
  address: "0x25ab3efd52e6470681ce037cd546dc60726948d3"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xd393abfa63b48fd71a2f7079d0987b35352d073ce9ed6664d53b96d0eb81b47d.sol
  proxy_of: "0xf7dace615099950410bd07f52427a0448429518a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1"
value:
  usd: 80684
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade so executeSwap accepts a release from an initiator with real code through ERC-1271, or lets the provider settle otherwise.
evidence_level: onchain
checks:
- id: exec-sel
  selector: "0xf7dace615099950410bd07f52427a0448429518a"
  fn: executeSwap(uint256,bytes32,bytes32,address,bool)
  says: the implementation has executeSwap, the provider's claim on a posted swap
  for: [what, evidence-1]
- id: ecrec
  bytecode: "0xf7dace615099950410bd07f52427a0448429518a"
  has: 60015afa
  says: the implementation calls the ecrecover precompile with all remaining gas
  for: [what, evidence-1]
- id: no-1271
  selector: "0xf7dace615099950410bd07f52427a0448429518a"
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 selector in the implementation
  for: [what, action, evidence-1]
- id: exec-sig
  call: "0x25ab3efd52e6470681ce037cd546dc60726948d3"
  data: "0x827c87cc0101a07528c0d800000000003f4b11460000354e7c006b1e438b00c302003c021111111111111111111111111111111111111111111111111111111111111111222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000001234"
  override:
    "0x25ab3efd52e6470681ce037cd546dc60726948d3":
      stateDiff:
        "0x58a418340d5072652ac6c947230911882606711c67dc6715acaa78b91c20ee7f": "0x0000000000000000000000000000000000000000000000000abcde0000000001"
  reverts_with: Invalid signature
  says: with a swap posted for initiator 0xabcde (slot 0xce), executeSwap stops at the release signature check
  for: [what, evidence-1, justification]
- id: exec-ok
  call: "0x25ab3efd52e6470681ce037cd546dc60726948d3"
  data: "0x827c87cc01010642ac00d80000000000380e89db0000147260006b1e4fd7003c0202ca22526dde541ed5f2b46a845e17149474ec627e16d62e4c81b753d45f9099e680a4ca5358ba6cfd6d7eeb577ee291f0f3893061c8b3ca502023afbaabf5f044b86700000000000000000000000095e9b5e124044b8e2426c4363ae0cf5698a25c6d0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x0000000000000000000000000000000000001234"
  override:
    "0x25ab3efd52e6470681ce037cd546dc60726948d3":
      stateDiff:
        "0xe124bfb3317590b755a2929e92fed36eb7241ab77870bc76ff240613ed8c19b2": "0x000000000000006ff75d4fdd32dda8f1b1a113c6c2bbe80957a3980000000001"
  is: "0x"
  says: with a swap posted for initiator 0x6ff75d4f, executeSwap goes through on that initiator's real release signature
  for: [what, evidence-1, justification, notes]
- id: exec-other
  call: "0x25ab3efd52e6470681ce037cd546dc60726948d3"
  data: "0x827c87cc01010642ac00d80000000000380e89db0000147260006b1e4fd7003c0202ca22526dde541ed5f2b46a845e17149474ec627e16d62e4c81b753d45f9099e680a4ca5358ba6cfd6d7eeb577ee291f0f3893061c8b3ca502023afbaabf5f044b86700000000000000000000000095e9b5e124044b8e2426c4363ae0cf5698a25c6d0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x0000000000000000000000000000000000001234"
  override:
    "0x25ab3efd52e6470681ce037cd546dc60726948d3":
      stateDiff:
        "0xe124bfb3317590b755a2929e92fed36eb7241ab77870bc76ff240613ed8c19b2": "0x000000000000006ff75d4fdd32dda8f1b1a113c6c2bbe80957a3990000000001"
  reverts_with: Invalid signature
  says: the same signature fails when another initiator is stored, so executeSwap checks the stored initiator's signature
  for: [what, evidence-1, justification, notes]
- id: cancel-open
  call: "0x25ab3efd52e6470681ce037cd546dc60726948d3"
  data: "0x54d6a2b70101a07528c0d800000000003f4b11460000354e7c006b1e438b00c302003c02"
  from: "0x0000000000000000000000000000000000001234"
  override:
    "0x25ab3efd52e6470681ce037cd546dc60726948d3":
      stateDiff:
        "0x58a418340d5072652ac6c947230911882606711c67dc6715acaa78b91c20ee7f": "0x0000000000000000000000000000000000000000000000000abcde0000000001"
  is: "0x"
  says: once that posted swap has expired, any caller can cancel it
  for: [what, evidence-2]
- id: cancel-pays
  source: "0x25ab3efd52e6470681ce037cd546dc60726948d3"
  file: contracts/Flattened.sol
  line: 2207
  has: _safeTransfer(tokenForIndex[tokenIndex], _initiatorFromPosted(postedSwap), _amountFrom(encodedSwap), tokenIndex);
  says: in the verified predecessor, a lead for the live code, cancelSwap pays the posted amount back to the initiator
  for: [notes]
- id: exec-pred
  source: "0x25ab3efd52e6470681ce037cd546dc60726948d3"
  file: contracts/Flattened.sol
  line: 2243
  has: _checkReleaseSignature(encodedSwap, recipient, r, s, v, _initiatorFromPosted(postedSwap));
  says: in the verified predecessor, executeSwap recovers the release signature of the stored initiator
  for: [notes]
- id: release-sig
  call: "0x25ab3efd52e6470681ce037cd546dc60726948d3"
  data: "0xab115fd801010642ac00d80000000000380e89db0000147260006b1e4fd7003c0202ca22526dde541ed5f2b46a845e17149474ec627e16d62e4c81b753d45f9099e680a4ca5358ba6cfd6d7eeb577ee291f0f3893061c8b3ca502023afbaabf5f044b8670000000000000000000000006ff75d4fdd32dda8f1b1a113c6c2bbe80957a39900000000000000000000000095e9b5e124044b8e2426c4363ae0cf5698a25c6d"
  from: "0x666d6b8a44d226150ca9058beebafe0e3ac065a2"
  at: 26619462
  reverts_with: Invalid signature
  says: a target-side release here pays only on the named initiator's own release signature
  for: [what, notes]
- id: fee-usdc
  call: "0x25ab3efd52e6470681ce037cd546dc60726948d3"
  fn: serviceFeeCollected(uint8)(uint256)
  args: [1]
  is: 377743546
  says: Meson's service fees held here include 377.74 USDC
  for: [whose]
- id: fee-usdt
  call: "0x25ab3efd52e6470681ce037cd546dc60726948d3"
  fn: serviceFeeCollected(uint8)(uint256)
  args: [2]
  is: 52818772
  says: and 52.82 USDT
  for: [whose]
- id: pool1-owner
  call: "0x25ab3efd52e6470681ce037cd546dc60726948d3"
  fn: ownerOfPool(uint40)(address)
  args: [1]
  is: "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"
  says: liquidity pool 1 belongs to provider 0x0014eb4a
  for: [whose]
- id: pool1-usdc
  call: "0x25ab3efd52e6470681ce037cd546dc60726948d3"
  fn: poolTokenBalance(address,address)(uint256)
  args: ["0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"]
  is: 25301534838
  says: that pool holds 25,301.53 USDC of provider liquidity here
  for: [whose]
- id: pool1-usdt
  call: "0x25ab3efd52e6470681ce037cd546dc60726948d3"
  fn: poolTokenBalance(address,address)(uint256)
  args: ["0xdac17f958d2ee523a2206206994597c13d831ec7", "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"]
  is: 46336063114
  says: and 46,336.06 USDT
  for: [whose]
- id: lp-withdraw
  selector: "0xf7dace615099950410bd07f52427a0448429518a"
  fn: withdraw(uint256,uint48)
  says: the implementation has the providers' withdraw of their pool liquidity
  for: [whose]
- id: owner
  storage: "0x25ab3efd52e6470681ce037cd546dc60726948d3"
  slot: "0x134"
  is: "0x000000000000000000000000000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1"
  says: the owner at the block is 0x39ddcf1f
  for: [admin, action, justification, evidence-3]
- id: owner-eoa
  code: "0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1"
  is: empty
  says: the owner is an account without code
  for: [justification, evidence-3]
- id: owner-live
  nonce: "0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1"
  min: 239
  says: the owner has sent 239 transactions
  for: [justification, evidence-3]
- id: owner-upgrade
  call: "0x25ab3efd52e6470681ce037cd546dc60726948d3"
  fn: upgradeTo(address)()
  args: ["0xf7dace615099950410bd07f52427a0448429518a"]
  from: "0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1"
  is: []
  says: the owner can upgrade the implementation
  for: [admin, action, justification, evidence-3, upgradeable]
- id: other-upgrade
  call: "0x25ab3efd52e6470681ce037cd546dc60726948d3"
  fn: upgradeTo(address)()
  args: ["0xf7dace615099950410bd07f52427a0448429518a"]
  from: "0x0000000000000000000000000000000000001234"
  reverts_with: Caller is not the owner
  says: anyone else cannot
  for: [admin, notes]
sources:
- who: "skylenet:T-01a273f1-8268-723a-a52f-e9b394989481"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude (Anthropic)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: exec-ok and exec-other on the live code: executeSwap passes on a real release signature only when its signer is the stored initiator; ecrecover, no ERC-1271; live owner EOA upgrades"
  claims: "b785fd70afc5ea4de59d8be0da5aaf698ac0f50247898bf17ea21a39c625f94a"
related:
- contract-25ab3efd-meson-swap-sig-ecdsa-only
- contract-6b750547-signature-rechecked
---

## What happens

For a Meson swap posted here, a provider pays the user on the other chain against the user's release signature, then claims the posted funds here; that claim checks the signature again with ECDSA only. If the user's account takes real code in between, the claim fails.

## Evidence

- [executeSwap](https://etherscan.io/address/0xf7dace615099950410bd07f52427a0448429518a#code) calls ecrecover and pays only on the stored initiator's signature; the code has no ERC-1271 selector.
- Once a posted swap expires, anyone can [cancel it](https://etherscan.io/address/0x25ab3efd52e6470681ce037cd546dc60726948d3#code).
- [The owner](https://etherscan.io/address/0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1), an account without code that has sent transactions, can upgrade the code.

## Reviewer notes

### Mechanism

Proxy 0x25ab3efd runs unverified implementation 0xf7dace61 (decompiled in code/). A user posts a swap here; the posted value (initiator above bit 40, pool index below) sits in the map at slot 0xce. The bonded provider pays the recipient on the target chain with release or directRelease, which take the initiator's release signature (release-sig), then claims here with executeSwap and the same signature. On the live code, executeSwap goes through on a real release signature when its signer is the stored initiator (exec-ok) and fails with "Invalid signature" when another initiator is stored (exec-other); the code calls the ecrecover precompile and has no ERC-1271 selector. Under EIP-8151 the recovery returns no address once the initiator's account has real code, so the claim fails; after expiry anyone can cancel the swap (cancel-open). The provider has paid on the other chain and loses its claim. The owner 0x39ddcf1f, a live account, can upgrade (owner-upgrade): a simple update, LOW.

### Checks

- Header facts at block 26,620,000. exec-ok and exec-other replay the signature of a real directRelease here (tx 0x54b4f692, block 26,619,463) against a posted swap set by override.
- Leads only, not claims about the live code: the verified predecessor (Flattened.sol 2199-2252) recovers the stored initiator in executeSwap (exec-pred) and pays a cancelled swap back to the initiator (cancel-pays); the decompiled cancelSwap refuses a swap not funded by its initiator, which then waits on the premium manager's cancelSwapTo.
- Ruled out: a fixed gas amount; the recovery forwards all gas (GAS before STATICCALL). No path pays the provider for a posted swap without the release signature in the decompiled code.
- whose is mixed: Meson's service fees (377.74 USDC, 52.82 USDT) sit beside provider pool 1's liquidity (25,301.53 USDC, 46,336.06 USDT), which providers withdraw; the rest is WBTC and posted swaps.
- Explorer lead: in blocks 26,500,000 to 26,620,000 nobody called executeSwap here; swaps were posted and released with directRelease. The path is open, not shown in use.

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26620000.
- 2026-12-14: judgment written for issue #2586; proposed LOW (a live owner can upgrade).
- 2026-12-14: confirmed for #2598: the release check read on the live code by override calls; whose read from fees and pool 1; LOW kept.
