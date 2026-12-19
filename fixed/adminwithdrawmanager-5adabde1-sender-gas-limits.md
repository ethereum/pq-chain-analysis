---
id: adminwithdrawmanager-5adabde1-sender-gas-limits
format: 2
title: AdminWithdrawManager withdrawals fail on their sender's tight gas limits
status: candidate
severity: LOW
justification: The withdrawal has 620 gas of headroom, less than the 3,100 more a recovery can cost, so it fails
  as sent at activation.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5adabde1b6aedf8f768f782fff1b1cc396416f00'
  name: AdminWithdrawManager
  label: 'Across: Admin Withdraw Manager 2'
  code: verified
  code_url: https://etherscan.io/address/0x5adabde1b6aedf8f768f782fff1b1cc396416f00#code
  copies: 2
  family: 3c296e91867cd5c9a7b0757169ad18f6
  upgradeable: 'no'
  admin: '0x4c45f70b1d9a7a6d1984daccad74d0e973b73f01'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 255
impact: liveness
action: 'Re-estimate the gas limit: the least that carries this withdrawal today is 94,852, 620 below the 95,472
  its sender gave it.'
evidence_level: executed
checks:
- id: signed
  source: '0x5adabde1b6aedf8f768f782fff1b1cc396416f00'
  file: contracts/periphery/counterfactual/AdminWithdrawManager.sol
  lines:
  - 99
  - 102
  has: if (ECDSA.recover(_hashTypedDataV4(structHash), signature) != signer) revert InvalidSignature();
  says: the signed path recovers the signer with ECDSA and accepts only the signer it stores
  for:
  - evidence-1
  - what
- id: pay
  source: '0x5adabde1b6aedf8f768f782fff1b1cc396416f00'
  file: contracts/periphery/counterfactual/AdminWithdrawManager.sol
  lines:
  - 105
  - 106
  has: address to = abi.decode(params, (WithdrawParams)).user;
  says: the recipient is the user committed in the params, paid through the deposit clone's execute
  for:
  - what
- id: ecr
  source: '0x5adabde1b6aedf8f768f782fff1b1cc396416f00'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin, given all the gas of the call; no amount is set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x5adabde1b6aedf8f768f782fff1b1cc396416f00'
  fn: signer()(address)
  is: '0xddb199ca909901299adcab370c3c8212cea80afe'
  says: the signer the contract stores at the block is 0xddb199ca909901299adcab370c3c8212cea80afe
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0xddb199ca909901299adcab370c3c8212cea80afe'
  is: empty
  says: the signer's account has no code, so the change still recovers it
  for:
  - evidence-3
- id: signer-code-replay
  code: '0xddb199ca909901299adcab370c3c8212cea80afe'
  at: 26351313
  is: empty
  says: the signer's account had no code at the block the withdrawal was replayed in
  for:
  - evidence-3
- id: sender-code
  code: '0xb4db65281ea38f464b0ef804a1e63be1d4c87d02'
  is: empty
  says: the withdrawal's sender has no code and sets its own gas limit
  for:
  - what
- id: tx
  tx: '0xe651f57be5e0e9bb4d540065084562b304609e75b60dbeba0b8e32209b928e57'
  to: '0x5adabde1b6aedf8f768f782fff1b1cc396416f00'
  ok: true
  says: a real withdrawal sent straight to this contract succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: calldata
  call: '0x5adabde1b6aedf8f768f782fff1b1cc396416f00'
  data: '0x72c858ff000000000000000000000000acc94536242e5f691e71636c20cab8e8fe1940cb0000000000000000000000004ecffb4a23e26ae937bd9185969c8bb71073fbb90000000000000000000000000000000000000000000000000000000000000120000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000000000000000000000010289e7e0608f00000000000000000000000000000000000000000000000000000000000001808074a3fb3d0d111bd8e01a2d68713c44a0b66693a744bb94eb1ef18f70637c6e000000000000000000000000000000000000000000000000000000006aecf4fc00000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000000400000000000000000000000005adabde1b6aedf8f768f782fff1b1cc396416f00000000000000000000000000dfacea7d8a6f01130e9bb2874ecd42d7d84d16800000000000000000000000000000000000000000000000000000000000000002f2f0a1aa53ae30defb357a1b4872fbcd250086cea8e7cb5067a9baed2eaba65da02abbec5a3ade2c2ef8347eff517fbc3a49bc888f7859b01ec1dc2d922928da00000000000000000000000000000000000000000000000000000000000000416f99498a02b243ed0d734794dc9eaee32b2105e6e796752e2b0e8724910451955b01fb954f3185e2bfe164f9f329c0fee0e49ee285acfe4e7e5bb4bb5e8347ba1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xb4db65281ea38f464b0ef804a1e63be1d4c87d02'
  at: 26351313
  is: 0x
  says: the transaction's own calldata passes this contract's signature check at the block before it
  for:
  - notes
- id: r-today
  replay: '0xe651f57be5e0e9bb4d540065084562b304609e75b60dbeba0b8e32209b928e57'
  run: today
  ok: true
  says: replayed today the withdrawal reproduces its receipt
  for:
  - evidence-2
  - what
- id: r-8151
  replay: '0xe651f57be5e0e9bb4d540065084562b304609e75b60dbeba0b8e32209b928e57'
  run: eip8151
  ok: false
  says: under EIP-8151 the same withdrawal fails as sent
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paid
  logs: '0xacc94536242e5f691e71636c20cab8e8fe1940cb'
  topic: '0x9b1bfa7fa9ee420a16e124f794c35ac9f90472acc99140eb2f6447c714cad8eb'
  from: 26351314
  to: 26351314
  count: 1
  has: '0x000000000000000000000000dfacea7d8a6f01130e9bb2874ecd42d7d84d168'
  says: in that block the deposit clone paid the withdrawal's user
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5adabde1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: PQ-18, LOW, a candidate because no eip8151_more_gas run is on record. A real withdrawal to this contract
    (0xe651...d4e8b9, block 26,351,314) succeeds today with 620 gas of headroom and fails as sent under EIP-8151:
    the transaction''s 95,472 gas limit carries the call at 94,852 at least and 94,851 reverts, so 620 spare is
    under the 3,100 a cold recovery adds. The only recovery on the path is this contract''s own, signedWithdrawToUser''s
    ECDSA check, which gives the precompile all remaining gas (ECDSA.sol 190), so the sender re-estimates rather
    than the contract changing. The refuter agreed with no objection and re-read the transaction''s calldata, the
    bisect (94,852 vs 94,851), both dossier runs and the signer (0xddb1...0afe, no code, nonce 0, 60 recoveries
    traced to block 26,437,694). The clone path is ruled out: its dispatcher makes no precompile call and checks
    only msg.sender. The receipt''s 93,562 gas is after a refund and is not used as the margin.'
- who: "reader-63"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The withdrawal 0xe651... calls signedWithdrawToUser directly and needs 94,852 gas of the 95,472 its sender gave (620 spare), while its own ecrecover takes all the gas of the call (ECDSA.sol 190)."
  claims: "49b4a9e1a4384aa7824ce8f3e36bcabdd79d3841a55a5084cb24a42dbec6e1a0"
related: []
---

## What happens

AdminWithdrawManager pays a deposit out to the user named in it when a signature recovers to the signer it stores, and the recovery gets all the gas of the call. A real withdrawal had 620 gas to spare, less than the 3,100 more a recovery can cost under EIP-8151, so it fails as sent.

## Evidence

- [signedWithdrawToUser](https://etherscan.io/address/0x5adabde1b6aedf8f768f782fff1b1cc396416f00#code) recovers the signature with ecrecover, which takes all the gas of the call; no gas amount is set.
- [Withdrawal 0xe651…d4e8b9](https://etherscan.io/tx/0xe651f57be5e0e9bb4d540065084562b304609e75b60dbeba0b8e32209b928e57) succeeds today with 620 gas to spare and fails replayed under EIP-8151 as sent.
- The signer [0xddb1…0afe](https://etherscan.io/address/0xddb199ca909901299adcab370c3c8212cea80afe) is an account without code, so the change still recovers it and no signature is refused.

## Reviewer notes

### Mechanism

signedWithdrawToUser (AdminWithdrawManager.sol 86-107) checks the deadline, hashes the EIP-712 struct, recovers the signer with ECDSA.recover (102), compares it with the stored signer, consumes the nonce and calls the deposit clone's execute for the user named in the params (105-106). The recovery is OpenZeppelin's ecrecover builtin (ECDSA.sol 190), which takes all but 1/64 of the gas; the code sets no gas amount. The stored signer is 0xddb1...0afe, an account with no code and nonce 0. This address holds nothing at the block; the ETH paid out sits in the deposit clone. Tx 0xe651... (block 26,351,314) calls signedWithdrawToUser directly (selector 0x72c858ff, one call) from 0xb4db..., an account with no code that sets its own limit: 95,472 given, 93,562 used in the receipt, and 94,852 the least gas that carries it (eth_call bisect at block 26,351,313), 620 below the limit. The dossier's replay reproduces the receipt today and fails as sent under EIP-8151 (94,679 gas used). A second withdrawal, 0x4416... (block 26,416,329), had 122,491 given, 119,319 used and 121,825 as the least that passes (666 spare), and also fails under EIP-8151 as sent (120,479 gas used). Neither has an eip8151_more_gas run, and the study's published replays.tsv lists neither transaction.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed in the code: the recovery is the ecrecover builtin (ECDSA.sol 190) with no gas figure; the contract passes no gas.
- Ruled out: a bundled step that checks the same signer: 0xe651... is one direct call to signedWithdrawToUser; the deposit clone's dispatcher makes no call to the precompile, and the leaf implementation it runs has no recovery in its source.
- Ruled out: a signature refusal: the signer has no code at the pinned block or at the replay block, and the run with code at the signer (eip8151_signer_code, on 0x4416...) stops at 36,890 gas, unlike the 94,679 this failure uses.
- Ruled out: an implementation used only behind proxies: signer() and owner() answer at this address, calls are sent to it directly, and the deposit clones are separate contracts.
- Ruled out: the signer's own migration notice: the separate card adminwithdrawmanager-5adabde1-rotate-signer-before-migrating, not folded here.
- Ruled out: the second replay, 0x4416...: it fails as sent too (666 gas spare), but the card cites the tighter one.
- Ruled out: the other address running this code (the dossier counts 2): not named in the dossier's copies and not read here; this card is this address's own.

### Questions

- No eip8151_more_gas run is on record for either withdrawal, so that a higher gas limit carries it, and the gas it then uses, is not shown; the card rests on the recovery taking all the gas of the call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
