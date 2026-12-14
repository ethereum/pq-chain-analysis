---
id: contract-25ab3efd-signature-rechecked
format: 2
title: Meson liquidity providers can lose a claim if the user migrates mid-swap
status: candidate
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
  whose:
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
  says: in the verified predecessor, cancelSwap pays the posted amount back to the initiator
  for: [what, evidence-2]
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
reviews: []
related:
- contract-25ab3efd-meson-swap-sig-ecdsa-only
- contract-6b750547-signature-rechecked
---

## What happens

For a Meson swap posted here, a provider pays the user on the other chain against the user's release signature, then claims the posted funds here; that claim checks the signature again with ECDSA only. If the user's account takes real code in between, the claim fails.

## Evidence

- The [implementation](https://etherscan.io/address/0xf7dace615099950410bd07f52427a0448429518a#code) has executeSwap and calls ecrecover, with no ERC-1271 selector; a posted swap stops at "Invalid signature".
- An expired posted swap can be cancelled by anyone; the verified [predecessor](https://etherscan.io/address/0x25ab3efd52e6470681ce037cd546dc60726948d3#code) pays it back to the initiator.
- [The owner](https://etherscan.io/address/0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1), an account without code that has sent transactions, can upgrade the code.

## Reviewer notes

### Mechanism

Proxy 0x25ab3efd runs unverified implementation 0xf7dace61 (decompiled in code/). A user posts a swap with postSwapWithSignature or postSwapFromInitiator; the posted value (initiator above bit 40, pool index below) sits in the map at slot 0xce. The bonded provider locks on the target chain and pays the recipient there with release or directRelease, which recover the initiator's release signature (release-sig shows the same check here). It then calls executeSwap here with the same signature; the verified predecessor (Flattened.sol 2222-2257) recovers it against the stored initiator (exec-pred), and the live code stops at the same check (exec-sig). Under EIP-8151 the recovery returns no address once the initiator's account has real code, so executeSwap reverts, and after expiry anyone can cancel (cancel-open), which pays the initiator (cancel-pays). The provider has paid on the other chain and loses its claim. The owner 0x39ddcf1f can upgrade (owner-upgrade): LOW.

### Checks

- Header facts at block 26,620,000; the posted-swap slot 0xce was found from a real simpleExecuteSwap (0x70ac6dae), after which keccak(encodedSwap, 0xce) holds 1.
- Ruled out: a fixed gas amount; the recovery forwards all gas (GAS before STATICCALL).
- In the 1,000 blocks before the block, swaps here were paid with simpleExecuteSwap (no signature) and released with directRelease; no SwapPosted log. The path is open, not shown in use.
- The premium manager 0x666d6b8a holds cancelSwapTo (after expiry, to any address), a possible manual remedy, not read further.

### Questions

- Whose is the $80,684 held: providers' pools, posted swaps or Meson's fees? Only the pool balances by index would tell, so whose stays empty.

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26620000.
- 2026-12-14: judgment written for issue #2586; proposed LOW (a live owner can upgrade).
