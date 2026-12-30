---
id: allowancemodule-cfbfac74-delegate-ecdsa-keys
format: 2
title: "A forged delegate signature spends the allowance a Safe has granted"
status: confirmed
severity: MEDIUM
justification: "One forged delegate key takes that delegate's allowance; each Safe can remove the delegate."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  name: "AllowanceModule"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 18561217
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Tell Safes to remove delegates with plain ECDSA accounts, and offer a module that checks post-quantum signatures."
evidence_level: executed
checks:
- id: recover
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ecrecover"
  for: [what, evidence-1, justification]
- id: no-contract
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 261
  has: "revert(\"Contract signatures are not supported by this module\");"
  says: "a signed transfer has no contract-signature form"
  for: [notes, evidence-1]
- id: limit
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 168
  has: "newSpent <= allowance.amount"
  says: "a transfer cannot pass what is left of the allowance"
  for: [what, notes]
- id: pays
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 279
  has: "safe.execTransactionFromModule(to, amount, \"\", Enum.Operation.Call)"
  says: "the module makes the Safe pay"
  for: [what, notes]
- id: allowance
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: getTokenAllowance(address,address,address)(uint256[5])
  args: ["0x2bf916f8169ed2a77324d3e168284fc252ae4087", "0xd656374ceb16e2df41e8c66eb71b8f30a63b422d", "0x0000000000000000000000000000000000000000"]
  is: [1000000000000000000000, 0, 1440, 29974369, 8]
  says: "a live delegate may spend 1,000 ETH of this Safe, and the amount renews every 1,440 minutes"
  for: [what, evidence-3, whose]
- id: enabled
  call: "0x2bf916f8169ed2a77324d3e168284fc252ae4087"
  fn: isModuleEnabled(address)(bool)
  args: ["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"]
  is: true
  says: "this Safe has the module enabled"
  for: [evidence-2, evidence-3]
- id: delegate-plain
  code: "0xd656374ceb16e2df41e8c66eb71b8f30a63b422d"
  is: empty
  says: "this delegate is a plain account, so its ECDSA key is what counts"
  for: [evidence-3]
- id: taken
  call: "0x2222222222222222222222222222222222222222"
  data: "0x00000000"
  override:
    "0x2222222222222222222222222222222222222222":
      code: "0x62000184620000715f395f5f620001845f5f73cfbfac74c26f8647cbdb8c5caf80bb5b32e431345af162000035573d5f5f3e3d5ffd5b62000024620001f55f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af16200006c573d5f5f3e3d5ffd5b60205ff34515641a0000000000000000000000002bf916f8169ed2a77324d3e168284fc252ae4087000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a77ac00000000000000000000000000000000000000000000003635c9adc5dea0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e05fcc23807536bee418f142d19fa0d21bb0cff700000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041064cadd9b99e7c3fee036fe69be5864462ef23d887b69126d80655f02bc0898a3a0feab67c71511da78d19c00e859aa71f03c8976c5740c7291f6b61150510541c000000000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ac"
    "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134":
      stateDiff:
        "0x22b217c713edd9341f3709ef32cdda34e169795a2e643e9a73f26fd87b1f6266": "0xa8034dc835bfeee0585cc8d3e05fcc23807536bee418f142d19fa0d21bb0cff7"
        "0x9673f6e87866fcbcaf9d7615dfb9a091d248de53338b390a85c6d1c3514b3b7f": "0x000801bf8d0105a00000003635c9adc5dea000000000003635c9adc5dea00000"
  is: "0x00000000000000000000000000000000000000000000003635c9adc5dea00000"
  says: "with a test key in the delegate's place, its signature moves 1,000 ETH from the Safe to the attacker"
  for: [what, evidence-2, justification]
- id: other-key
  call: "0x2222222222222222222222222222222222222222"
  data: "0x00000000"
  override:
    "0x2222222222222222222222222222222222222222":
      code: "0x62000184620000715f395f5f620001845f5f73cfbfac74c26f8647cbdb8c5caf80bb5b32e431345af162000035573d5f5f3e3d5ffd5b62000024620001f55f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af16200006c573d5f5f3e3d5ffd5b60205ff34515641a0000000000000000000000002bf916f8169ed2a77324d3e168284fc252ae4087000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a77ac00000000000000000000000000000000000000000000003635c9adc5dea0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e05fcc23807536bee418f142d19fa0d21bb0cff7000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000419deb63df82be65fb5d0fe985f0f5a1c67093375c5829a07a36a5c6311760651044895756ff3967e2aee0834f5720b9853ed10b4b2b9c7a2ae35df3e1b03e65a11b000000000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ac"
    "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134":
      stateDiff:
        "0x22b217c713edd9341f3709ef32cdda34e169795a2e643e9a73f26fd87b1f6266": "0xa8034dc835bfeee0585cc8d3e05fcc23807536bee418f142d19fa0d21bb0cff7"
        "0x9673f6e87866fcbcaf9d7615dfb9a091d248de53338b390a85c6d1c3514b3b7f": "0x000801bf8d0105a00000003635c9adc5dea000000000003635c9adc5dea00000"
  reverts_with: "expectedDelegate == signer"
  says: "another key's signature is refused"
  for: [evidence-2, notes]
- id: remove
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0xdd43a79f000000000000000000000000d656374ceb16e2df41e8c66eb71b8f30a63b422d0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x2bf916f8169ed2a77324d3e168284fc252ae4087"
  is: "0x"
  says: "the Safe can remove a delegate and its allowances"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM holds: each Safe's owners must remove the delegate (many parties, no module owner); forgery shown on the module (taken 1,000 ETH, other key refused); whose=users backed by the allowance check."
  claims: "5d4c30aaf22b6a1c994efd12da96ef8af2982776d1e868191f343a02bd193f04"
related: [allowancemodule-cfbfac74-sender-gas-limits, allowancemodule-cfbfac74-signed-shortcut-lost]
---

## What happens

This module lets a delegate spend a set allowance of a Safe's money on an ECDSA signature that anyone can submit. A quantum attacker who recovers a delegate's key signs a transfer to itself and takes what is left of the allowance, again each time the allowance renews.

## Evidence

- [executeAllowanceTransfer](https://etherscan.io/address/0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134#code) recovers the delegate's signature with ecrecover and accepts no contract signature.
- In a simulation, a test key in a delegate's place signs away 1,000 ETH of [this Safe](https://etherscan.io/address/0x2bf916f8169ed2a77324d3e168284fc252ae4087); another key is refused.
- One [delegate](https://etherscan.io/address/0xd656374ceb16e2df41e8c66eb71b8f30a63b422d) of that Safe, a plain account, may spend 1,000 ETH, and its allowance renews every day.

## Reviewer notes

### Mechanism

executeAllowanceTransfer (AlowanceModule.sol 150) checks the amount against the allowance, checkSignature (241) requires the recovered signer to be the named delegate of that Safe, and transfer (276) makes the Safe pay through execTransactionFromModule. The recovery reads the delegate's key only, never its account, so a delegate that moves its account to post-quantum authorisation and keeps no code on it stays forgeable here.

The fix is each Safe's: removeDelegate, or disabling the module, both by the Safe's own transaction. The module has no owner and cannot change. A Safe is rated as one wallet: its owners can act alone, so MEDIUM. Moving the Safe's owners to post-quantum keys does not protect it while the delegate stays.

A delegate that is a contract cannot sign here; it calls the module itself.

### Checks

- eth_getCode at block 26,732,540: 15,003 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,732,540: no answer
- Sourcify for 0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134: verified, name AllowanceModule
- value at block 26,732,540: 0.00 ETH + 1 priced token = $9,999
- Open allowances at the block, read for every Safe, delegate and token the module's SetAllowance logs name (3,633): 1,515 Safes have the module enabled. Delegates without contract code can take about $18.6 million from 593 Safes, each Safe and token counted once, as the smaller of open allowance and balance. Twelve tokens without a price in the count are left out.
- The value is that total, not what the module holds.
- Whose the $9,999 on the module's own address is, was not established; no function pays it out.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209, from a search for contracts with money that obey a carded address.
