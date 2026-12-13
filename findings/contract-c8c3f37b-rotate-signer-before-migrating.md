---
id: contract-c8c3f37b-rotate-signer-before-migrating
format: 2
title: Paid entries stop if the verifier key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the verifier's account takes real code; the admin Safe can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8c3f37be6133e37abeb9ad75c6dfa98f94178c8'
  code: bytecode
  code_url: https://etherscan.io/address/0xc8c3f37be6133e37abeb9ad75c6dfa98f94178c8#code
  proxy_of: '0xcd81fac8ba13ae0fe4208a127a3c19bb423d8aab'
  copies: 2
  family: d5202848b3b71bbb1fd9815826c536b3
  upgradeable: 'yes'
  admin: '0x70f279fa72c82110a0bb4745d6283b790190c33f'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 46
impact: liveness
action: Replace the verifier with setVerifier before the verifier key's account moves to real code; an EIP-7702
  delegation needs no change.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xcd81fac8ba13ae0fe4208a127a3c19bb423d8aab'
  has: 60015afa
  says: the code calls the ECDSA precompile 0x01 forwarding all gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0xcd81fac8ba13ae0fe4208a127a3c19bb423d8aab'
  has: 7f31d0f32a2bf586eef5a49271b7386e3575da7e9ceee81fa50361e8038987ea01541691160361253d57
  says: the recovered address is compared with the stored verifier slot, jumping to the revert on mismatch
  for:
  - evidence-1
  - justification
  - what
- id: wrong-sig
  bytecode: '0xcd81fac8ba13ae0fe4208a127a3c19bb423d8aab'
  has: 57726f6e67207369676e6174757265
  says: the mismatch reverts with the text Wrong signature
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xcd81fac8ba13ae0fe4208a127a3c19bb423d8aab'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer with code through ERC-1271
  for:
  - what
- id: verifier
  call: '0xc8c3f37be6133e37abeb9ad75c6dfa98f94178c8'
  fn: verifier()(address)
  is: '0x24b053713b79f7e86fc1084999cb51df6c3aceac'
  says: the stored verifier key at the block
  for:
  - action
  - what
- id: verifier-code
  code: '0x24b053713b79f7e86fc1084999cb51df6c3aceac'
  is: empty
  says: the verifier's account has no code at the block
  for:
  - notes
- id: paused
  call: '0xc8c3f37be6133e37abeb9ad75c6dfa98f94178c8'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: tx
  tx: '0x04aadc91f8586ff7666272bf9570754b2f122090699c57666326f0ff8a4abae7'
  to: '0xc8c3f37be6133e37abeb9ad75c6dfa98f94178c8'
  ok: true
  says: a call to the signed entry function succeeded on 2026-10-23
  for:
  - evidence-2
  - what
- id: setverifier
  bytecode: '0xcd81fac8ba13ae0fe4208a127a3c19bb423d8aab'
  has: 5b6116c76130ed565b6001600160a01b0381166116dc811515612d22565b6001600160a01b037f31d0f32a2bf586eef5a49271b7386e3575da7e9ceee81fa50361e8038987ea0154167fece0bf81fd8f6889c8c3a1f3b057df878a9e1a0501fd4d62c77822fe3570d28f5f80a36001600160a01b03167fffffffffffffffffffffffff00000000000000000000000000000000000000007f31d0f32a2bf586eef5a49271b7386e3575da7e9ceee81fa50361e8038987ea015416177f31d0f32a2bf586eef5a49271b7386e3575da7e9ceee81fa50361e8038987ea015556
  says: setVerifier runs the role check at 0x30ed, emits SetVerifier and writes the new address into the verifier
    slot
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admin-check
  bytecode: '0xcd81fac8ba13ae0fe4208a127a3c19bb423d8aab'
  has: 5b335f9081527fb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d602052604090205460ff161561312557565b7fe2517d3f000000000000000000000000000000000000000000000000000000005f52336004525f60245260445ffd
  says: the role check at 0x30ed requires role 0 (DEFAULT_ADMIN_ROLE) of the caller, else reverts
  for:
  - action
  - evidence-3
  - justification
  - what
- id: upgrade
  bytecode: '0xcd81fac8ba13ae0fe4208a127a3c19bb423d8aab'
  has: 6118a66130ed56
  says: upgradeToAndCall runs the same DEFAULT_ADMIN_ROLE check before upgrading
  for:
  - admin
  - what
- id: safe-admin
  call: '0xc8c3f37be6133e37abeb9ad75c6dfa98f94178c8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x70f279fa72c82110a0bb4745d6283b790190c33f'
  is: true
  says: the Safe 0x70f279fa holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - admin
  - evidence-3
  - justification
  - what
- id: safe-threshold
  call: '0x70f279fa72c82110a0bb4745d6283b790190c33f'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs 2 signatures
  for:
  - evidence-3
  - what
- id: safe-owners
  call: '0x70f279fa72c82110a0bb4745d6283b790190c33f'
  fn: getOwners()(address[])
  is:
  - '0x0f975c6cc9ff439b5164046825c465b9d319a5fd'
  - '0x3c2cb8f0c6fe44f35827faca5b19a7a50aca9b1e'
  - '0xb048152fa0d2bf6f1c012c617661afa2ab7a3de3'
  says: the Safe has three owners
  for:
  - notes
- id: treasury
  call: '0xc8c3f37be6133e37abeb9ad75c6dfa98f94178c8'
  fn: treasury()(address)
  is: '0x70f279fa72c82110a0bb4745d6283b790190c33f'
  says: the treasury that receives payments is the same Safe
  for:
  - admin
  - whose
- id: forward
  bytecode: '0xcd81fac8ba13ae0fe4208a127a3c19bb423d8aab'
  has: 7f31d0f32a2bf586eef5a49271b7386e3575da7e9ceee81fa50361e8038987ea00541647905af1
  says: after an entry the contract sends its whole balance to the treasury slot
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc8c3f37be6133e37abeb9ad75c6dfa98f94178c8'
  is: 0
  says: the proxy holds no ETH at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c8c3f37b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified entry proxy: paid entry needs a quote from the stored verifier; live; the 2-of-3 admin
    Safe can setVerifier or upgrade. PQ-17 INFORMATIONAL candidate. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified proxy: paid entry needs a quote signed by the stored verifier; live (pause clear); admin Safe can setVerifier or upgrade. Bytecode and call checks back each part; stays candidate. PQ-17 INFORMATIONAL."
  claims: "1bc209a8f19e75ad9ba589526a17f7f0735e79c9f7036431bef2043873efc7d5"
related: []
---

## What happens

Users make paid entries by sending ETH with a quote signed by a stored verifier key, checked with ECDSA; the path is live and not paused. If that key's account takes real code, entries revert; an EIP-7702 delegation keeps working. A 2-of-3 admin Safe can replace the key or upgrade the code.

## Evidence

- [The code](https://etherscan.io/address/0xcd81fac8ba13ae0fe4208a127a3c19bb423d8aab#code) compares the recovered address with the stored verifier and reverts with "Wrong signature" otherwise.
- [A paid entry](https://etherscan.io/tx/0x04aadc91f8586ff7666272bf9570754b2f122090699c57666326f0ff8a4abae7) on 2026-10-23 went through the signed path.
- [setVerifier](https://etherscan.io/address/0xc8c3f37be6133e37abeb9ad75c6dfa98f94178c8#readProxyContract) is open to the admin role, which a 2-of-3 Safe holds.

## Reviewer notes

### Mechanism

The proxy runs unverified code at 0xcd81fac8. Selector 0x23240621 is payable: it checks the pause flag, a minimum value, a per-user blacklist, a duration of 1 to 24, a deadline, a used-signature map, slippage and referral inputs, and compares the signed quote with a Uniswap v4 pool price. It then recovers the signature with ECDSA (precompile 0x01, all gas forwarded), compares the result with the verifier slot (ERC-7201 base 0x31d0...ea01) and reverts 'Wrong signature' on mismatch. On success it stores the entry for msg.sender, pays referral shares and sends the whole balance to the treasury (slot ...ea00), the Safe 0x70f279fa. setVerifier (0x5437988d) runs onlyRole(DEFAULT_ADMIN_ROLE) (mapping 0xb7db2dd0, role 0) and writes slot ...ea01; upgradeToAndCall uses the same role check. The Safe 0x70f279fa (Safe 1.4.1, threshold 2 of 3 owners) holds that role at the block. The verifier 0x24b05371 is an account with no code and nonce 0. Pause, unpause and setBlacklist need SYNCER_ROLE; paused() is false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a verifier with code: the selector 0x1626ba7e is absent from the implementation, and the only comparison after the recovery is with the stored verifier.
- Ruled out: a fixed gas amount: the recovery is called as PUSH1 0x01 GAS STATICCALL, forwarding all gas, so EIP-8151 alone breaks nothing.
- Ruled out: a path closed at the block: paused() is false, and a transaction through the signed function succeeded at block 26,253,557.
- Ruled out: a direct path without the signature: the other state-changing selectors are admin or SYNCER_ROLE functions (setTreasury, setPercentages, pool settings, setVerifier, upgrade, pause, blacklist); none records an entry.
- Ruled out: funds held here: the proxy holds 0 ETH and forwards each payment to the treasury Safe, so nothing is locked if the key stops working.
- Ruled out: the verified ParkToken source shipped with the proxy's verification is not the code that runs: name() reverts at the block while verifier() answers.

### Questions

- Which accounts besides the Safe 0x70f279fa hold DEFAULT_ADMIN_ROLE or SYNCER_ROLE? Only RoleGranted/RoleRevoked logs of 0xc8c3f37b show it.
- Who holds the verifier key 0x24b05371 (a backend service of the team or another party)? It has never sent a transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
