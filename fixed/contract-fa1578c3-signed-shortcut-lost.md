---
id: contract-fa1578c3-signed-shortcut-lost
format: 2
title: Trading contract's signed approvals fail if its key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signing key's account takes real code; that key keeps its direct calls and can
  upgrade the proxy.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa1578c380311a1c4171ee5386ab87d67cc14ac7'
  code: bytecode
  code_url: https://etherscan.io/address/0xfa1578c380311a1c4171ee5386ab87d67cc14ac7#code
  proxy_of: '0x3d615fabc3fd28a8a92efc160b41eb0a7e17a836'
  copies: 2
  family: 2e7c4a6a49fdb933549860dd1eb11b61
  upgradeable: 'yes'
  admin: '0x9b288bb8e08a3b943023557387fbed83c2f8cc4b'
value:
  usd: 3
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the signing key's account takes real code, upgrade this proxy to code with a new key if signed approvals
  are still needed.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xfa1578c380311a1c4171ee5386ab87d67cc14ac7'
  slot: '0x0'
  is: '0x3d615fabc3fd28a8a92efc160b41eb0a7e17a836'
  says: slot 0 of the proxy holds the implementation 0x3d61...a836
  for:
  - proxy_of
  - upgradeable
- id: fallback
  bytecode: '0xfa1578c380311a1c4171ee5386ab87d67cc14ac7'
  has: 600080543682833781823684845af4
  says: the proxy's fallback delegate-calls the address in slot 0 with the full calldata
  for:
  - proxy_of
- id: admin
  storage: '0xfa1578c380311a1c4171ee5386ab87d67cc14ac7'
  slot: '0x1'
  is: '0x9b288bb8e08a3b943023557387fbed83c2f8cc4b'
  says: slot 1 of the proxy, the account allowed to upgrade, is the signing key 0x9b28...cc4b
  for:
  - action
  - admin
  - evidence-2
  - justification
  - upgradeable
- id: upg
  bytecode: '0xfa1578c380311a1c4171ee5386ab87d67cc14ac7'
  has: 6001546001600160a01b03163314608357600080fd5b600080546001600160a01b0319166001600160a01b0392909216919091179055
  says: upgradeDelegate requires the caller to equal slot 1 and then writes the new implementation into slot 0
  for:
  - action
  - admin
  - evidence-2
  - justification
  - upgradeable
- id: upg-other
  call: '0xfa1578c380311a1c4171ee5386ab87d67cc14ac7'
  fn: upgradeDelegate(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: another caller cannot upgrade the proxy
  for:
  - evidence-2
- id: disp
  bytecode: '0x3d615fabc3fd28a8a92efc160b41eb0a7e17a836'
  has: 600080358060e01c908163fa461e33146102ae5782908263c89e4361146102615750508063
  says: the implementation's dispatcher routes 0xfa461e33 and 0xc89e4361 first, then the remaining selectors
  for:
  - evidence-1
  - what
- id: len
  bytecode: '0x3d615fabc3fd28a8a92efc160b41eb0a7e17a836'
  has: 6041811461011d5760401461009d57
  says: isValidSignature takes a 65-byte or a 64-byte signature
  for:
  - evidence-1
- id: rec
  bytecode: '0x3d615fabc3fd28a8a92efc160b41eb0a7e17a836'
  has: 5b8252828160808460015afa50739b288bb8e08a3b943023557387fbed83c2f8cc4b815114610110578152f35b50630b135d3f60e11b8152f3
  says: the signature goes to ecrecover with all gas and the ERC-1271 value is returned only if it recovers the
    constant key 0x9b28...cc4b
  for:
  - action
  - evidence-1
  - justification
  - what
- id: junk-sig
  call: '0xfa1578c380311a1c4171ee5386ab87d67cc14ac7'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000011b'
  is: '0x00000000'
  says: through the proxy, a signature that does not recover the key is refused
  for:
  - evidence-1
  - what
- id: deleg
  bytecode: '0x3d615fabc3fd28a8a92efc160b41eb0a7e17a836'
  has: 5b81925061028333739b288bb8e08a3b943023557387fbed83c2f8cc4b146102d0565b81601719360191826018833760401c6001600160a01b03165af4
  says: 0xc89e4361 compares the caller with the key and then delegate-calls an address taken from the calldata with
    all gas
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: deleg-guard
  bytecode: '0x3d615fabc3fd28a8a92efc160b41eb0a7e17a836'
  has: 5b156102d757565b600080fd
  says: the caller comparison reverts when the caller is not the key
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: deleg-other
  call: '0xfa1578c380311a1c4171ee5386ab87d67cc14ac7'
  data: '0xc89e4361'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: another caller cannot use 0xc89e4361
  for:
  - evidence-2
  - whose
- id: settle
  bytecode: '0x3d615fabc3fd28a8a92efc160b41eb0a7e17a836'
  has: 5b61004d33610389565b36818037808036818073a88800cd213da5ae406ce248380802bd53b476475af1
  says: settleOrders checks the caller against the operator list and forwards the calldata to a fixed contract with
    all gas
  for:
  - what
- id: wl
  bytecode: '0x3d615fabc3fd28a8a92efc160b41eb0a7e17a836'
  has: 739b288bb8e08a3b943023557387fbed83c2f8cc4b73ceeffb0cb54aa4632656d9356fdb17242fbca99482149114171717156104515756
  says: the constant operator list includes the signing key
  for:
  - what
- id: signer-code
  code: '0x9b288bb8e08a3b943023557387fbed83c2f8cc4b'
  is: empty
  says: the signing key has no code
  for:
  - evidence-2
  - justification
- id: signer-nonce
  nonce: '0x9b288bb8e08a3b943023557387fbed83c2f8cc4b'
  min: 231
  says: the signing key has sent transactions
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fa1578c3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified proxy for 0x3d61…a836: isValidSignature answers valid only when ECDSA recovers the constant
    key 0x9b28…cc4b (also proxy admin); if that key''s account takes code only the signed approvals fail, since
    it can still act directly (0xc89e4361) and upgrade (upgradeDelegate). Moved from signer-upgrade-only to signed-shortcut-lost
    (PQ-19), INFORMATIONAL, candidate on bytecode, following the ruling on contract-5b93d80d. Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the implementation's isValidSignature returns 0x1626ba7e only when ecrecover gives the constant key 0x9b28...cc4b; that key's caller-gated delegatecall and upgradeDelegate stay open"
  claims: "db9aba5f0b6beb9de1d6eac56ca976689587216da882a34ff37a435aaed84a2e"
related: []
---

## What happens

This trading contract answers ERC-1271 signature checks as valid only if ECDSA recovers one key fixed in its code. If that key's account takes real code, its signatures stop counting; the key can still act here by direct call. An EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xfa1578c380311a1c4171ee5386ab87d67cc14ac7#code) recovers the signature with ECDSA and answers valid only for one key fixed in the code.
- [The signing key](https://etherscan.io/address/0x9b288bb8e08a3b943023557387fbed83c2f8cc4b) has no code; by direct call it can run code it names here and replace the code this proxy runs.

## Reviewer notes

### Mechanism

This address is a 265-byte unverified proxy: its fallback DELEGATECALLs the address in storage slot 0 (0x3d615f...a836), and upgradeDelegate(address) (0x2da4e75c) replaces slot 0 when the caller equals slot 1 (0x9b288b...cc4b). The implementation is unverified bytecode. Its dispatcher routes 0x1626ba7e, isValidSignature(bytes32,bytes), to 0x7c. A 65-byte signature (0x11d) or a 64-byte compact one (0x9d) is checked for low s, sent to the ecrecover precompile by STATICCALL with all remaining gas (0xef), and the result is compared with the constant 0x9b288b...cc4b (PUSH20 at 0xf1); only a match returns 0x1626ba7e. The key is a constant in the implementation, so only a new implementation replaces it, and the same key is the one allowed to call upgradeDelegate. Function 0xc89e4361 (0x261) requires CALLER == the same key and DELEGATECALLs an address taken from calldata with all gas. settleOrders (0x0965d04b, 0x44) checks the caller against a constant operator list that includes the key (0x389) and forwards the calldata to the fixed contract 0xa88800...7647. All of these check the caller only, so they keep working when the key's account has real code; only signatures the contract approves through ERC-1271 are lost.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a key with code: isValidSignature compares only the ecrecover result with the constant (bytes 0xe4-0x11c); there is no code-size branch.
- Ruled out: a fixed gas amount: the recovery STATICCALL passes GAS (all remaining gas), so the change breaks nothing by itself.
- Ruled out: the old root issue signer-upgrade-only: the key is replaceable only by an upgrade, but it keeps acting by direct call (0xc89e4361, settleOrders, upgradeDelegate), so only the signed shortcut is lost, as for the same code idiom in the 1inch maker 0x5b93d80d (its card moved to signed-shortcut-lost).
- Ruled out: unused implementation: this address is a proxy with its own state (slot 0 and slot 1 set) and holds tokens; the dossier shows no calls in the 90 days to the block and no recorded recoveries, which I could not check further without logs, so no venue that asks this ERC-1271 answer is named.
- Ruled out: funds locked: the key can still move the holdings through 0xc89e4361 by a direct call, which EIP-8151 does not affect; a call from another address reverts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
