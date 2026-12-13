---
id: bescwrappedeth-94b89226-minter-key
format: 2
title: Wrapped BESC mints from one backend EOA a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: One backend EOA minted recently; fixed in the code, and the token cannot be upgraded, so a new deployment is needed.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b"
  name: "BESCWrappedETH"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a new wBESC whose mint is a contract that verifies post-quantum signatures, and migrate holders.
evidence_level: source
primitive: ecrecover
checks:
- id: mint-backend
  source: '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  file: BESCWrappedETH.sol
  lines: [604, 605]
  has: 'require(msg.sender == backend, "Only backend can mint");'
  says: mint is limited to the backend address
  for: [what, justification, evidence-1]
- id: backend-fixed
  source: '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  file: BESCWrappedETH.sol
  line: 553
  has: backend = _backend;
  says: the constructor fixes the backend and no setter changes it
  for: [what, justification, action]
- id: backend-getter
  source: '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  file: BESCWrappedETH.sol
  line: 467
  has: address public backend;
  says: backend is a public address
  for: [what]
- id: backend
  call: '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  fn: backend()(address)
  is: '0x57118d83e76dee7db5c6b71da12b2cd625ebab9d'
  says: the backend is 0x57118d83e76dee7db5c6b71da12b2cd625ebab9d
  for: [what, justification, evidence-2]
- id: backend-code
  code: '0x57118d83e76dee7db5c6b71da12b2cd625ebab9d'
  is: delegation
  says: the backend is an EOA with a 23-byte EIP-7702 delegation, not a contract
  for: [what, justification]
- id: supply
  call: '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  fn: totalSupply()(uint256)
  is: '17646510701825'
  says: 17,646.510701825 wBESC are outstanding
  for: [what, evidence-3]
- id: mint-tx
  tx: '0xaf1f8bfca4c1e30c9fc961ff1418c6e82bf0c1d78fc610d5451e572c25950972'
  to: '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  ok: true
  says: a mint transaction to wBESC succeeded at block 26,514,486
  for: [evidence-2, what]
- id: mint-log
  logs: '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0x000000000000000000000000926cc674001206761f0c08b7b8448543a41854fe']
  from: 26514486
  to: 26514486
  min: 1
  says: wBESC minted to 0x926cc674001206761f0c08b7b8448543a41854fe in that block
  for: [evidence-2, what]
- id: no-impl
  storage: '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [upgradeable, notes]
- id: no-upgrade
  selector: '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  fn: upgradeTo(address)
  absent: true
  says: the token has no upgradeTo function
  for: [upgradeable, action]
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  is: '0'
  says: the contract holds no ETH
  for: [notes]
- id: held-own
  call: '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  is: '112720312904'
  says: the contract's balance of its own token is 112.720312904 wBESC
  for: [notes]
- id: held-hex
  call: '0x2b591e99afe9f32eaa6214f7b7629768c40eeb39'
  fn: balanceOf(address)(uint256)
  args:
  - '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  is: '100000000'
  says: the contract holds 1.0 HEX
  for: [notes]
- id: held-1
  call: '0x05cd8430676f04b63b33c1ece124818858edfc4f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  is: '1000000000000000000'
  says: the contract holds 1.0 of this airdropped token (1e18 raw units)
  for: [notes]
- id: held-2
  call: '0x53fdca91fd33b9131b5ceade42a3edbd9b38edff'
  fn: balanceOf(address)(uint256)
  args:
  - '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  is: '1000000000000000000'
  says: the contract holds 1.0 of this airdropped token (1e18 raw units)
  for: [notes]
- id: held-3
  call: '0x496a35a65c00b4aed125d19df3871e6b4cb05188'
  fn: balanceOf(address)(uint256)
  args:
  - '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  is: '1000000000000000000'
  says: the contract holds 1.0 of this airdropped token (1e18 raw units)
  for: [notes]
- id: held-4
  call: '0x1018444a18f82995626e063387d89ee761b32740'
  fn: balanceOf(address)(uint256)
  args:
  - '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  is: '1000000000000000000'
  says: the contract holds 1.0 of this airdropped token (1e18 raw units)
  for: [notes]
- id: held-5
  call: '0x108a908a51fe79f84584d2da02c38ca588bc442d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  is: '1000000000000000000'
  says: the contract holds 1.0 of this airdropped token (1e18 raw units)
  for: [notes]
- id: held-6
  call: '0xf82d598ce6fce9f2d46f046fc46653e3284040aa'
  fn: balanceOf(address)(uint256)
  args:
  - '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  is: '1000000000000000000'
  says: the contract holds 1.0 of this airdropped token (1e18 raw units)
  for: [notes]
- id: held-7
  call: '0x37dabad8ac496148596196fe9adeb54ee3111c78'
  fn: balanceOf(address)(uint256)
  args:
  - '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  is: '1000000000000000000'
  says: the contract holds 1.0 of this airdropped token (1e18 raw units)
  for: [notes]
- id: held-8
  call: '0x290b3b9f7661a6834135be44c3475aef987fa3b2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  is: '1000000000000000000'
  says: the contract holds 1.0 of this airdropped token (1e18 raw units)
  for: [notes]
- id: held-9
  call: '0x00e2b6d170740c15bf9fb01d0b6e77c0d4510e32'
  fn: balanceOf(address)(uint256)
  args:
  - '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  is: '1000000000000000000'
  says: the contract holds 1.0 of this airdropped token (1e18 raw units)
  for: [notes]
- id: held-10
  call: '0xf242509f9e6075d0287dbcc82d1819098504da33'
  fn: balanceOf(address)(uint256)
  args:
  - '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  is: '1000000000000000000'
  says: the contract holds 1.0 of this airdropped token (1e18 raw units)
  for: [notes]
- id: held-11
  call: '0x3e391e5cb8ea766c93134faf486e6393158032c2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  is: '1000000000000000000'
  says: the contract holds 1.0 of this airdropped token (1e18 raw units)
  for: [notes]
- id: held-12
  call: '0x4921bb864de2e557939b074be20ff4b98723b86b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  is: '0'
  says: the contract holds none of this airdropped token at the block
  for: [notes]
- id: held-13
  call: '0x16613999219f9b56bededbf3722e44c4c2045300'
  fn: balanceOf(address)(uint256)
  args:
  - '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  is: '0'
  says: the contract holds none of this airdropped token at the block
  for: [notes]
- id: held-14
  call: '0xf92df61e6b9aa7e82821766085ef5eb160018f75'
  fn: balanceOf(address)(uint256)
  args:
  - '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  is: '0'
  says: the contract holds none of this airdropped token at the block
  for: [notes]
- id: held-15
  call: '0x93fb4459f48f379ba865eb55dddc292c702ff569'
  fn: balanceOf(address)(uint256)
  args:
  - '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  is: '0'
  says: the contract holds none of this airdropped token at the block
  for: [notes]
- id: manual-send
  source: '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  file: BESCWrappedETH.sol
  lines: [910, 913]
  has: 'function manualSend() external authorized'
  says: manualSend sends the contract's whole ETH balance to marketingFeeReceiver
  for: [notes]
- id: authorize-grant
  source: '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  file: BESCWrappedETH.sol
  lines: [399, 403]
  has: 'function authorize(address account) public onlyOwner'
  says: only the owner grants the authorized modifier that gates manualSend
  for: [notes]
sources:
- who: "skylenet:T-01a26390-9365-75ba-89e4-13210dced431, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source and chain reads settle it: mint only for the constructor-fixed backend EOA (7702-delegated), recent mint tx, no upgrade path, holdings and exits read."
  claims: "cc3154efbe54c23d8c0ec52989a11e51bcdf5689b9f2478ea37dd45f082eded3"
related: []
---

## What happens

Wrapped BESC mints only for its backend, fixed in its code. That backend is an EOA with a 23-byte EIP-7702 delegation, and it called the token directly to mint recently. A quantum attacker who derives its key mints wBESC without limit; the token cannot be upgraded, so the fix is a new deployment.

## Evidence

- [mint](https://etherscan.io/address/0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b#code) requires `msg.sender == backend`, and the constructor fixes that address.
- [This transaction](https://etherscan.io/tx/0xaf1f8bfca4c1e30c9fc961ff1418c6e82bf0c1d78fc610d5451e572c25950972) called the token directly and minted 32.786168695 wBESC.
- [wBESC](https://etherscan.io/token/0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b) has 17,646.510701825 tokens outstanding; no USD value is stated.

## Reviewer notes

### Mechanism

Wrapped BESC is a plain ERC20 at 0x94b89226. mint(to,amount) (BESCWrappedETH lines 604-610) requires msg.sender == backend and mints without a cap. The constructor sets backend at line 553; there is no setter, and the token is not a proxy and has no upgrade function. At the block, backend() is 0x57118d83e76dee7db5c6b71da12b2cd625ebab9d, an EOA whose account carries a 23-byte EIP-7702 delegation (0xef0100...), not a contract; the delegation does not gate a transaction the account sends itself. The mint transaction 0xaf1f8bfc was sent by that address to the token and emitted a Transfer from the zero address to 0x926cc674. The burn path charges a 0.1% bridge fee, so the token is a bridge wrapper. The contract holds 112.720312904 wBESC of its own token and 1.0 each of a dozen airdropped tokens, none of which the registry prices, so the value is $0 and whose is left empty. A quantum attacker who derives the backend key mints wBESC without limit; the only fix is a new deployment and a holder migration.

### Checks

- Header facts read at block 26,590,000: no proxy, no upgrade function, name BESCWrappedETH.
- Ruled out: a contract backend. backend() answers 0x57118d83 and eth_getCode there is a 23-byte EIP-7702 delegation, not contract code.
- Ruled out: a setter or an upgrade. The source sets backend only in the constructor, and the runtime code has no upgradeTo selector and no DELEGATECALL.
- The value is what the contract holds, $0: balanceOf reads of every token the study's transfer scan shows received (112.720312904 wBESC of its own, 1.0 each of 11 airdropped tokens, 1.0 HEX, and four airdrops already spent to zero) and no ETH; the registry prices none of them.
- Ruled out: another exit for the contract's funds. manualSend (lines 910-913) sends the whole ETH balance to marketingFeeReceiver, and only the owner grants its authorized modifier (line 403); no function sweeps the contract's tokens out.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26,590,000; judgment written from the verified source, the backend call and code, and the mint transaction.
- 2026-12-11: confirmed by parithosh:01a25b38-d1bd; backed the held value with balanceOf reads of every token the transfer scan shows received and the ETH balance, read the exits (manualSend), and closed the value question.
- 2026-12-11: the lead's ruling on #1838 rates single-key minters LOW where one owner or role admin can move the mint; this card keeps MEDIUM because the backend is fixed in the constructor with no setter and the token is not upgradeable, so the fix is a new deployment that holders move to.
