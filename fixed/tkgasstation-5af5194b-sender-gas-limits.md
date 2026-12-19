---
id: tkgasstation-5af5194b-sender-gas-limits
format: 2
title: Relayed account calls with tight gas limits set before EIP-8151 fail
status: candidate
severity: LOW
justification: Relayed calls sent with a tight limit set before activation revert; the code sets no gas, so the
  sender's limit decides.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5af5194b4b0909eb978e3cf1e25333852277f07d'
  name: TKGasStation
  project: turnkey
  code: verified
  code_url: https://etherscan.io/address/0x5af5194b4b0909eb978e3cf1e25333852277f07d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell relayers that call execute to re-estimate gas limits set before EIP-8151; a real relayed transfer with
  a tight limit reverts.
evidence_level: executed
checks:
- id: st-exec
  source: '0x5af5194b4b0909eb978e3cf1e25333852277f07d'
  file: src/TKGasStation/TKGasStation.sol
  lines:
  - 58
  - 60
  has: ITKGasDelegate(_target).execute(_to, _ethAmount, _data);
  says: execute is open to any caller and calls the target account's logic with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: st-deleg
  source: '0x5af5194b4b0909eb978e3cf1e25333852277f07d'
  file: src/TKGasStation/TKGasStation.sol
  line: 48
  has: return delegatedTo == TK_GAS_DELEGATE;
  says: the target must hold an EIP-7702 delegation to the stored TKGasDelegate logic
  for:
  - evidence-1
  - what
- id: tkd
  call: '0x5af5194b4b0909eb978e3cf1e25333852277f07d'
  fn: TK_GAS_DELEGATE()(address)
  is: '0x955d84139e7621bc571b117d8eb5d28a4a222c6f'
  says: the logic it routes to is 0x955d...2c6f
  for:
  - what
- id: contact
  source: '0x5af5194b4b0909eb978e3cf1e25333852277f07d'
  file: src/TKGasStation/TKGasStation.sol
  line: 11
  has: '@custom:security-contact security@turnkey.com'
  says: the verified source names Turnkey's security contact
  for:
  - what
- id: gascall
  bytecode: '0x5af5194b4b0909eb978e3cf1e25333852277f07d'
  has: 5af1
  says: 'the runtime code calls with GAS then CALL: all remaining gas'
  for:
  - evidence-1
- id: d-exec
  source: '0x955d84139e7621bc571b117d8eb5d28a4a222c6f'
  file: src/TKGasStation/TKGasDelegate.sol
  lines:
  - 174
  - 175
  has: _executeNoReturn(_data[0:65], _data[65:81], _data[81:85], _to, _value, _data[85:]);
  says: the logic's execute(address,uint256,bytes) runs the signed single call
  for:
  - what
- id: d-valid
  source: '0x955d84139e7621bc571b117d8eb5d28a4a222c6f'
  file: src/TKGasStation/TKGasDelegate.sol
  line: 265
  has: _validateExecute(hash, _signature, _nonceBytes);
  says: the signature is checked before the call
  for:
  - what
- id: own
  source: '0x955d84139e7621bc571b117d8eb5d28a4a222c6f'
  file: src/TKGasStation/TKGasDelegate.sol
  line: 105
  has: return ECDSA.recoverCalldata(_hash, _signature) == address(this);
  says: the signature must recover the account itself
  for:
  - what
- id: ecgas
  source: '0x955d84139e7621bc571b117d8eb5d28a4a222c6f'
  file: lib/solady/src/utils/ECDSA.sol
  line: 104
  has: result := mload(staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20))
  says: recoverCalldata gives the ecrecover precompile all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: d-call
  source: '0x955d84139e7621bc571b117d8eb5d28a4a222c6f'
  file: src/TKGasStation/TKGasDelegate.sol
  line: 270
  has: if iszero(call(gas(), _outputContract, _ethAmount, ptr, _arguments.length, 0, 0)) {
  says: the signed call itself gets all remaining gas
  for:
  - justification
- id: tight-tx
  tx: '0xaf238c3a2e5cbb1755d417fa1b4397cd4f1176cab2580e0bee27d02a71cc930b'
  to: '0x5af5194b4b0909eb978e3cf1e25333852277f07d'
  ok: true
  says: relayer 0x68c1...0c5c sent this USDC transfer for account 0xc3a0...6c62 straight to this contract's execute,
    and it succeeded
  for:
  - action
  - evidence-2
  - what
- id: r-today
  replay: '0xaf238c3a2e5cbb1755d417fa1b4397cd4f1176cab2580e0bee27d02a71cc930b'
  run: today
  ok: true
  says: it passes as sent today on the fork engine
  for:
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0xaf238c3a2e5cbb1755d417fa1b4397cd4f1176cab2580e0bee27d02a71cc930b'
  run: eip8151
  ok: false
  says: it reverts under EIP-8151 alone at its sender's gas limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: acct
  code: '0xc3a037f5edcabec717736e222e21bdd47fd96c62'
  is: delegation
  target: '0x955d84139e7621bc571b117d8eb5d28a4a222c6f'
  says: the account holds an EIP-7702 delegation to the logic, which still recovers under EIP-8151
  for:
  - what
- id: isdel
  call: '0x5af5194b4b0909eb978e3cf1e25333852277f07d'
  fn: isDelegated(address)(bool)
  args:
  - '0xc3a037f5edcabec717736e222e21bdd47fd96c62'
  is: true
  says: this contract accepts that account as a target
  for:
  - evidence-2
- id: relayer
  code: '0x68c128a1fdfa6c638175096c9cdb486a43670c5c'
  is: empty
  says: the sender is a plain account, which sets its own gas limit
  for:
  - action
- id: rnonce
  nonce: '0x68c128a1fdfa6c638175096c9cdb486a43670c5c'
  is: 823
  says: the sender has nonce 823 at the block
  for:
  - notes
- id: same1
  tx: '0x9dcac6ad6b146b86e9c31f84294476832a964bba3bcdb32a3be92fa9fb903a71'
  to: '0x5af5194b4b0909eb978e3cf1e25333852277f07d'
  ok: true
  says: a call by the same sender with limit 86,472 that used 67,475
  for:
  - notes
- id: same2
  tx: '0x4cd2fa6385fd10737b1f690f7141209d9e40c0b54b55732e4d6b7a0e1d177489'
  to: '0x5af5194b4b0909eb978e3cf1e25333852277f07d'
  ok: true
  says: another call by the same sender with limit 86,472 that used 67,475
  for:
  - notes
- id: other1
  tx: '0xb1a8f4483efd495d83d83532e380ae2435aee7b4d4b4230b58c1966f1d0ab91c'
  to: '0x5af5194b4b0909eb978e3cf1e25333852277f07d'
  ok: true
  says: another relayer's call to this contract (limit 480,931, 380,557 used)
  for:
  - notes
- id: other2
  tx: '0x9f77a4524ff3cce2019ee68117eabbf051b88d724d79ddb088b6faa0ae7ffc75'
  to: '0x5af5194b4b0909eb978e3cf1e25333852277f07d'
  ok: true
  says: a third relayer's call to this contract (limit 254,281, 195,042 used)
  for:
  - notes
- id: r-pass
  replay: '0x9f77a4524ff3cce2019ee68117eabbf051b88d724d79ddb088b6faa0ae7ffc75'
  run: eip8151
  ok: true
  says: that call passes under EIP-8151 alone
  for:
  - notes
- id: recent
  tx: '0xe07f14137e1bf832324ebf8357d1f4cfe47eef7f8cd856712f990ccb396c06d9'
  to: '0x5af5194b4b0909eb978e3cf1e25333852277f07d'
  ok: true
  says: this contract was called at block 26,438,086
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 raises the price of a recovery; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5af5194b, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Row added in this review: Turnkey TKGasStation relay. execute (any caller) calls a TKGasDelegate
    account with all gas; the delegate''s recovery and target call also take all gas, so the sender''s limit decides.
    LOW PQ-18, impact liveness, candidate: replay 0xaf23...930b (relayer 0x68c1...0c5c, 900,000 USDC transfer for
    0xc3a0...6c62, limit 86,472, used 84,575) passes today and reverts under EIP-8151 alone; the relayer reused
    a limit it had set for cheaper calls, while its other calls carry 1.28-1.36x margins, so the card covers tight
    limits set before activation. No more-gas run exists, so no number in the action. Replay records copied into
    this row''s dossier by the author. Refuter agreed with no objection.'
related: []
---

## What happens

This contract relays calls an account signed to that account's TKGasDelegate logic, which recovers the signature given all gas. Under EIP-8151 a real relayed transfer sent with a tight gas limit reverts at that limit.

## Evidence

- [execute](https://etherscan.io/address/0x5af5194b4b0909eb978e3cf1e25333852277f07d#code) checks the account's delegation, then calls its logic with all gas; no gas amount is set in code.
- [A real relayed USDC transfer](https://etherscan.io/tx/0xaf238c3a2e5cbb1755d417fa1b4397cd4f1176cab2580e0bee27d02a71cc930b) succeeds today and reverts replayed under EIP-8151 at its sender's limit.

## Reviewer notes

### Mechanism

execute (TKGasStation.sol 58-61), open to any caller, requires the target's code to be the EIP-7702 indicator to TK_GAS_DELEGATE (0x955d...2c6f; line 48) and calls it with all remaining gas. TKGasDelegate's execute (174-175) checks the signature first (265): recoverCalldata must return the account (105); Solady gives the precompile gas() (ECDSA.sol 104) and reverts when it returns nothing; the signed call gets gas() (270). Tx 0xaf23...930b (block 26,435,772), sent by 0x68c1...0c5c (no code; nonce 823) for account 0xc3a0...6c62 (a delegation to 0x955d...2c6f), moves 900,000 USDC with limit 86,472, 84,575 used. Under EIP-8151 alone it reverts after 84,562 gas: a recovery costs up to 3,100 more and 1,897 was left.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in code: this contract and the logic pass all remaining gas (line 60; ECDSA.sol 104; TKGasDelegate.sol 270).
- Ruled out: a bundled signed step or code at the signer: the only signature check is the account's own; the inner call is a USDC transfer; the account holds a delegation, which still recovers.
- Ruled out: the card belonging to the logic: it fixes no gas; the author of sender-gas-limits|0x39c9...0de3 proposed not-affected and pointed this replay here. The logic's own-key notice (tkgasdelegate-39c9fb02-7702-own-key-only) is not folded here.
- Ruled out: a lasting stop: 0x68c1...0c5c's 15 other transfers here for 0xc3a0...6c62 (blocks 26,409,363-26,438,086) had limits 1.28-1.36x their use (18,991-48,763 spare); the failing limit, 86,472, is the one it gave calls that used 67,475 (0x9dca...3a71, 0x4cd2...7489). Its limits track use, so only calls sent with an already tight limit fail.
- Ruled out: other relayers: 0xdc77...926d (0xb1a8...b91c) and 0xb6ea...e04e (0x9f77...fc75) left 1.26x and 1.30x; 0x9f77...fc75 replays ok under EIP-8151.
- Ruled out: an unused contract: it holds nothing but was called at block 26,438,086; no copies are listed.

### Questions

- No eip8151_more_gas replay of 0xaf238c3a2e5cbb1755d417fa1b4397cd4f1176cab2580e0bee27d02a71cc930b exists; that a higher limit passes rests on the code forwarding all gas, and how much more it needs is unmeasured. An eip8151_more_gas run would settle both.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
