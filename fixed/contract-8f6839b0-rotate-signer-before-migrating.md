---
id: contract-8f6839b0-rotate-signer-before-migrating
format: 2
title: Withdrawal reports stop if their signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the manager Safe can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f6839b0acd8d7c7d2f01c1c7ecca982ca354333'
  code: bytecode
  code_url: https://etherscan.io/address/0x8f6839b0acd8d7c7d2f01c1c7ecca982ca354333#code
  proxy_of: '0xb4d61d73d4f66ad07132fd71b073ba67f67db149'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer key through the manager-only signer setter before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x8f6839b0acd8d7c7d2f01c1c7ecca982ca354333'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xb4d61d73d4f66ad07132fd71b073ba67f67db149'
  says: the proxy runs the code at 0xb4d61d73
  for:
  - evidence-1
  - what
- id: domain
  bytecode: '0xb4d61d73d4f66ad07132fd71b073ba67f67db149'
  has: 7f46756c6c5769746864726177616c730000000000000000000000000000000000
  says: the EIP-712 domain name in the code is FullWithdrawals
  for:
  - what
- id: recover
  bytecode: '0xb4d61d73d4f66ad07132fd71b073ba67f67db149'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: lookup
  bytecode: '0xb4d61d73d4f66ad07132fd71b073ba67f67db149'
  has: 5b6001600160a01b0316600090815260cc602052604090205460ff16
  says: the recovered address is looked up in the signer mapping at slot 0xcc
  for:
  - evidence-1
  - justification
  - what
- id: report
  bytecode: '0xb4d61d73d4f66ad07132fd71b073ba67f67db149'
  has: 5b610c54888487878686610360565b610ca057
  says: the report function runs the signature check and branches to a revert when it fails
  for:
  - evidence-1
  - what
- id: setter
  bytecode: '0xb4d61d73d4f66ad07132fd71b073ba67f67db149'
  has: 7f4f6e6c79206d616e616765720000000000000000000000000000000000000000604482015260640161052956
  says: the setter reverts with Only manager for a caller without the role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setter-write
  bytecode: '0xb4d61d73d4f66ad07132fd71b073ba67f67db149'
  has: 5b6001600160a01b038216600081815260cc60209081526040918290208054
  says: after the manager check the setter writes the signer mapping at slot 0xcc
  for:
  - notes
- id: selector-set
  bytecode: '0xb4d61d73d4f66ad07132fd71b073ba67f67db149'
  has: 637ec2e278
  says: the dispatcher has the setter's selector 0x7ec2e278
  for:
  - action
- id: onlymanager
  call: '0x8f6839b0acd8d7c7d2f01c1c7ecca982ca354333'
  data: '0x7ec2e27800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Only manager
  says: the signer setter exists at the proxy and only a manager can call it
  for:
  - action
  - evidence-3
  - what
- id: no1271
  selector: '0xb4d61d73d4f66ad07132fd71b073ba67f67db149'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer contract through ERC-1271
  for:
  - notes
- id: init
  storage: '0x8f6839b0acd8d7c7d2f01c1c7ecca982ca354333'
  slot: '0x0'
  is: '0x1'
  says: the proxy is initialized
  for:
  - notes
- id: universe
  call: '0x8f6839b0acd8d7c7d2f01c1c7ecca982ca354333'
  fn: universe()(address)
  is: '0xc6306c52ea0405d3630249f202751ae3043056bd'
  says: the universe whose access controls decide who is a manager
  for:
  - notes
- id: acl
  call: '0xc6306c52ea0405d3630249f202751ae3043056bd'
  fn: accessControls()(address)
  is: '0xba86e2917a98c4d6bcb171516252348f1e06fffd'
  says: the access-control contract asked for the manager role
  for:
  - notes
- id: calls-vault
  bytecode: '0xb4d61d73d4f66ad07132fd71b073ba67f67db149'
  has: 63f47774d6338c8c
  says: the report path calls f47774d6 on the vault, passing the caller
  for:
  - evidence-1
  - what
- id: am-call
  bytecode: '0xb4d61d73d4f66ad07132fd71b073ba67f67db149'
  has: 6391c2c469
  says: the code reads accountManager() from the universe
  for:
  - notes
- id: vault-is-am
  call: '0xc6306c52ea0405d3630249f202751ae3043056bd'
  fn: accountManager()(address)
  is: '0xdd6e67942a9566a70446f7400a21240c5f71377c'
  says: the universe's account manager is the vault 0xdd6e6794
  for:
  - what
- id: vault-from-other
  call: '0xdd6e67942a9566a70446f7400a21240c5f71377c'
  data: '0xf47774d6000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Only core
  says: the vault refuses a caller without the core role
  for:
  - evidence-1
  - what
- id: vault-from-proxy
  call: '0xdd6e67942a9566a70446f7400a21240c5f71377c'
  data: '0xf47774d6000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x8f6839b0acd8d7c7d2f01c1c7ecca982ca354333'
  reverts_with: Not enabled for withdrawal
  says: called by this proxy, the vault passes the core check and fails only on the dummy input
  for:
  - evidence-1
  - what
- id: vault-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdd6e67942a9566a70446f7400a21240c5f71377c'
  is: '64305717944108928421'
  says: the vault holds about 64.3 ETH
  for:
  - what
- id: report-tx
  tx: '0x30f63cbd4bbad7e32b34a535875bf25fe86f00f4e12153bd9e8160dbf3d6cea9'
  to: '0xc72bc66d463c2001ec3635a8869f15edb7ad5d29'
  ok: true
  says: a report sent through the reporting contract 0xc72bc66d succeeded
  for:
  - evidence-2
- id: report-log
  logs: '0x8f6839b0acd8d7c7d2f01c1c7ecca982ca354333'
  topic: '0xc90f8afb052470fd58a2b1696be13e4cf6cd7abbbc0298e1f0f8e4bd51188c90'
  from: 18336428
  to: 18336428
  count: 1
  has: 000000000000000000000000000000000000000000000001c2033921b91b9600
  says: this proxy logged the report of 32.4268 ETH for 0xc72bc66d
  for:
  - evidence-2
- id: report-paid-vault
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdd6e67942a9566a70446f7400a21240c5f71377c'
  at: 18336427
  is: '109252094163000000000'
  says: the vault held 109.25 ETH before the report's block (76.83 ETH after it)
  for:
  - evidence-2
  - what
- id: report-paid-vault-after
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdd6e67942a9566a70446f7400a21240c5f71377c'
  at: 18336428
  is: '76825269604000000000'
  says: the vault held 76.83 ETH after the report's block
  for:
  - notes
- id: report-paid-to
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc72bc66d463c2001ec3635a8869f15edb7ad5d29'
  at: 18336428
  is: '32426824559000000000'
  says: the reporting contract held 32.4268 ETH after the report, the amount reported
  for:
  - evidence-2
  - what
- id: report-paid-to-before
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc72bc66d463c2001ec3635a8869f15edb7ad5d29'
  at: 18336427
  is: 0
  says: the reporting contract held nothing before the report's block
  for:
  - notes
- id: is-signer
  call: '0x8f6839b0acd8d7c7d2f01c1c7ecca982ca354333'
  data: '0x22bbe5540000000000000000000000009785f8e50229ebd2b3788452abc31d1942394e0c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x9785f8e5 is a listed signer at the block
  for:
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x9785f8e50229ebd2b3788452abc31d1942394e0c'
  is: empty
  says: the signer's account has no code
  for:
  - evidence-3
- id: signer-nonce
  nonce: '0x9785f8e50229ebd2b3788452abc31d1942394e0c'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - notes
- id: set-log
  logs: '0x8f6839b0acd8d7c7d2f01c1c7ecca982ca354333'
  topic: '0x22c8ccdbb6887dd0b9d69fe69380d6a10afadd7bc0a8bb21d52c6ace6c6c6ccf'
  from: 18191317
  to: 18191317
  count: 1
  has: 9785f8e50229ebd2b3788452abc31d1942394e0c
  says: the setter's event at block 18,191,317 names 0x9785f8e5 with flag 1
  for:
  - evidence-3
- id: set-tx
  tx: '0x0cac59ac5992af528fec9e043eadb44c3bffe081d24588023b24f358e8aa6799'
  to: '0x369ef7d1422db812e9d15ae0ffac06f35e1c7eb2'
  ok: true
  says: the transaction that set the signer went through the Safe 0x369ef7d1
  for:
  - evidence-3
- id: safe-manager
  call: '0xba86e2917a98c4d6bcb171516252348f1e06fffd'
  data: '0x956c1ca5000000000000000000000000369ef7d1422db812e9d15ae0ffac06f35e1c7eb2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the access controls count the Safe as a manager at the block
  for:
  - action
  - evidence-3
  - justification
- id: safe-threshold
  call: '0x369ef7d1422db812e9d15ae0ffac06f35e1c7eb2'
  fn: getThreshold()(uint256)
  is: 1
  says: the manager Safe needs one signature
  for:
  - notes
- id: init-tx
  tx: '0x7da8aefba862639730b09561d61f6f17592ca70c18a7fdf3329ce9bcf774b105'
  ok: true
  says: the proxy's creation transaction, whose input ends with the signer address immediately before the universe
    address this card's own universe check reads
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-8f6839b0, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3 / value-whose: ''holds no ETH'' is true but the reports release ETH from the core vault
    0xdd6e6794... (about 64.3 ETH, accepts this proxy as core); the card should say it controls that value; whose
    / children: the money at stake is the vault''s users'' withdrawals reached through f47774d6, not the proxy''s
    $0; the card names neither; key-state: whether any signer is set could not be checked without a wide log scan
    (the card was edited after this answer)'
- who: reader-11, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Initialized proxy (unverified) holding the core role: it accepts withdrawal reports only from listed
    ECDSA signers, and a passing report makes vault 0xdd6e6794 (about 64.3 ETH, ''Only core'') pay out ETH; the
    report at block 18,336,428 paid 32.43 ETH. The signer is 0x9785f8e5 (no code, nonce 0), set at block 18,191,317
    by manager Safe 0x369ef7d1 (threshold 1), which can replace it: rotate-signer-before-migrating, INFORMATIONAL
    PQ-17, not signer-upgrade-only HIGH. The refuter objected that the card hid the vault value; the author added
    it with checks, using leads from XATU logs, and resubmitted. Value basis stays held because the submit tool
    fixes it. Whether other signers exist, and whose ETH the vault holds, stay open questions.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 32 checks pass: ECDSA recovery against the stored signer list, a report that made vault 0xdd6e6794 pay 32.43 ETH, the vault's 64.3 ETH and its 'Only core' gate, the signer with no code, and the manager Safe that set it and can replace it. No other card covers this address."
  claims: "0681d61057f637349ea6912b8a11719eddc6fff8a9c9fbf37bfb97b2d5e3a2f2"
related: []
---

## What happens

This proxy accepts a signed full-withdrawal report only from a listed ECDSA signer, then has the system's vault, which holds about 64.3 ETH, pay the reported ETH out. If its signer's account takes real code, reports stop until a manager replaces it; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation's code](https://etherscan.io/address/0xb4d61d73d4f66ad07132fd71b073ba67f67db149#code) recovers the signer with ECDSA, checks it against a stored list, then calls the vault, which refuses callers other than its core modules.
- A [report](https://etherscan.io/tx/0x30f63cbd4bbad7e32b34a535875bf25fe86f00f4e12153bd9e8160dbf3d6cea9) made the [vault](https://etherscan.io/address/0xdd6e67942a9566a70446f7400a21240c5f71377c) pay 32.43 ETH to the reporting contract.
- The [signer](https://etherscan.io/address/0x9785f8e50229ebd2b3788452abc31d1942394e0c) is a key with no code; a [manager Safe](https://etherscan.io/address/0x369ef7d1422db812e9d15ae0ffac06f35e1c7eb2) set it and can replace it through a manager-only setter.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code at 0xb4d61d73. Function 0x0f823581 builds an EIP-712 digest (domain FullWithdrawals, version 1), recovers it with OpenZeppelin ECDSA (ecrecover with all remaining gas) and returns signers[recovered] from the mapping at slot 0xcc. The report function 0x7c1f56bc calls that check and reverts when it fails; it then reads universe().accountManager() (0xdd6e6794) and calls its f47774d6 with msg.sender. That vault refuses callers without the core role (Only core) and accepts this proxy. In the report at block 18,336,428 the vault's balance fell by 32.43 ETH and the caller 0xc72bc66d received the same amount, the figure in this proxy's report event. init sets its first argument (0x9785f8e5, per the creation transaction) as signer; function 0x7ec2e278 rewrites signers[address] after asking universe().accessControls() (0xba86e291, selector 0x956c1ca5) whether the caller is a manager. The 1-of-1 Safe 0x369ef7d1 is a manager and set the signer again at block 18,191,317. So the signer is replaced by a function, not only by an upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the ecrecover call forwards GAS, so the higher EIP-8151 price breaks nothing by itself.
- Ruled out: an ERC-1271 path for signers with code: the selector isValidSignature(bytes32,bytes) is absent from the implementation.
- Ruled out: signer-upgrade-only (the row's earlier root issue): the manager-only function 0x7ec2e278 rewrites the signer mapping without an upgrade, and the manager Safe holds the role at the block.
- Ruled out: a held value of $0 as the whole stake: the card's value is the proxy's own balance (the tool fixes basis held); what a forged report could release is the vault's ETH, about 64.3 ETH at the block, which belongs on an escrow basis.
- Ruled out: a dormant path: 48 report events appear in the external log index from block 18,336,428 to 20,234,472 (the first and last read here); none in the 90 days to the block per the dossier, but the signer, the manager and the vault's core role are all live.
- Other signers: the only signer-set event in the index is at block 18,191,317, for 0x9785f8e5; the creation
  transaction's input carries the same address. A signer written through neither path would stay invisible here.

### Questions

- Whose ETH does the vault 0xdd6e6794 hold (stakers of the system's networks, or the operator), so that whose can be set?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for #6132; other-signers question needs a wide log scan, left open. Holds.
- 2026-12-29: parithosh's read on #6132 (21:30): 50 logs on this proxy in all (one signer event, one upgrade, 48
  reports); only one signer-set, and the creation transaction sets the same address. Other-signers closed; whose
  stays open. Holds.
