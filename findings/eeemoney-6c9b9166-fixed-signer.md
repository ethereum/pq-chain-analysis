---
id: eeemoney-6c9b9166-fixed-signer
format: 2
title: Withdrawals stop if the fixed signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the key's account takes real code; the key is fixed in the contract and users
  cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2'
  name: EEEMoney
  code: verified
  code_url: https://etherscan.io/address/0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcc24bcc6d6139224a9bff8d8832091074ffe2716'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
evidence_level: source
checks:
- id: ecrecover
  source: '0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2'
  file: EEEMoney.sol
  lines:
  - 242
  - 245
  has: ecrecover(_mrs[0], _v, _mrs[1], _mrs[2]) == signature,
  says: shareWithdraw recovers the signature and compares it with the stored key
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2'
  file: EEEMoney.sol
  line: 87
  has: signature = _signature;
  says: the signing key is set in the constructor
  for:
  - evidence-2
  - justification
  - what
- id: caller
  source: '0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2'
  file: EEEMoney.sol
  line: 247
  has: require(users[msg.sender].isExist || syncIsExist(msg.sender),"User not exist");
  says: the withdrawal call requires the sender to be a registered user
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: sigcall
  call: '0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2'
  fn: signature()(address)
  is: '0x979330f7aafd4e757066a70c4dbfaac8423cf8b0'
  says: the stored signing key at the block is 0x979330f7aafd4e757066a70c4dbfaac8423cf8b0
  for:
  - what
- id: signer-code
  code: '0x979330f7aafd4e757066a70c4dbfaac8423cf8b0'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - evidence-3
  - justification
  - what
- id: signer-nouser
  call: '0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2'
  fn: users(address)(bool)
  args:
  - '0x979330f7aafd4e757066a70c4dbfaac8423cf8b0'
  is: false
  says: the signing key is not a registered user in this contract
  for:
  - evidence-3
  - justification
  - what
- id: signer-sync
  call: '0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2'
  fn: syncIsExist(address)(bool)
  args:
  - '0x979330f7aafd4e757066a70c4dbfaac8423cf8b0'
  is: false
  says: the signing key is not a registered user in the predecessor contract
  for:
  - evidence-3
  - justification
  - what
- id: lock
  call: '0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2'
  fn: lockStatus()(bool)
  is: true
  says: the contract is locked at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - what
- id: owner
  call: '0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2'
  fn: ownerWallet()(address)
  is: '0xcc24bcc6d6139224a9bff8d8832091074ffe2716'
  says: the owner wallet at the block is 0xcc24bcc6d6139224a9bff8d8832091074ffe2716
  for:
  - admin
  - what
- id: owner-code
  code: '0xcc24bcc6d6139224a9bff8d8832091074ffe2716'
  is: empty
  says: the owner wallet is an EOA at the block
  for:
  - what
- id: owner-nonce
  nonce: '0xcc24bcc6d6139224a9bff8d8832091074ffe2716'
  min: 1
  says: the owner wallet has sent transactions
  for:
  - what
- id: owner-user
  call: '0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2'
  fn: users(address)(bool)
  args:
  - '0xcc24bcc6d6139224a9bff8d8832091074ffe2716'
  is: true
  says: the owner wallet is a registered user
  for:
  - notes
- id: unlock
  source: '0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2'
  file: EEEMoney.sol
  line: 325
  has: require(msg.sender == ownerWallet, "Invalid ownerWallet");
  says: the owner can lock and unlock the contract
  for:
  - admin
  - what
- id: failsafe
  source: '0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2'
  file: EEEMoney.sol
  line: 312
  has: require(msg.sender == ownerWallet, "Only Owner Wallet");
  says: the owner can withdraw the contract's ETH
  for:
  - admin
- id: nosetter
  bytecode: '0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2'
  has: '600255'
  absent: true
  says: the runtime code has no PUSH1 2 SSTORE sequence
  for:
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 signature check in the runtime code
  for:
  - notes
- id: pool
  call: '0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2'
  fn: poolMoney()(uint256)
  is: 2875000000000000000
  says: poolMoney accounting is 2.875 ETH at the block
  for:
  - notes
- id: curr
  call: '0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2'
  fn: currUserID()(uint256)
  is: 389
  says: 389 user ids are assigned at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6c9b9166, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-194, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: EEEMoney (verified, not a proxy): shareWithdraw (EEEMoney.sol 239-303) requires ecrecover(_mrs[0],
    _v, _mrs[1], _mrs[2]) == signature (lines 242-245) and a registered caller, users[msg.sender].isExist || syncIsExist(msg.sender)
    (line 247). signature is written only in the constructor (line 87); no function writes it and the runtime code
    has no PUSH1 2 SSTORE sequence. The key 0x979330F7aaFd4e757066a70c4DbFAAC8423cF8b0 has no code at the block
    and is not a registered user in this contract or the predecessor 0xE90606828f08FA31e97fC594EC549e6749732a90,
    so a registered user sends the call and the key cannot vouch in that transaction: PQ-17 INFORMATIONAL migration
    notice, impact liveness, unfixed no-vouch. The contract is locked and holds no ETH at the block; ownerWallet
    0xCc24BCc6d6139224a9Bff8D8832091074ffE2716 is a live EOA registered user that can unlock and call failSafe.
    No ERC-1271 selector; action left empty because who holds the signing key is not shown. Refuter r-6c9b9166 agreed;
    no correction.'
- who: "reader-194"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 card holds: shareWithdraw compares ecrecover with the constructor-set key and requires a registered caller, so the key cannot vouch; key has no code, contract locked, owner EOA can unlock."
  claims: "c5aea2e8f7d6dfbfd3487e9e77223ef3f94ff2bd41a7e0579c8a96fb082cda40"
- who: "skylenet:T-01a299c0-032d-778d-9797-c9c90956a155, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Registered users submit the withdrawal signature and lose their withdrawal; the key does not lose, so third-party holds under the lead's clarification on #4368 and PQ-17's owner rulings (#3442, #3437). All checks re-run at the block."
  claims: "2dc875f98dec3fb8012fc8f308c03eafe8e1dfbe3761dbd33282fed58a03590c"
related: []
---

## What happens

Registered users withdraw with a signature that recovers to the stored key, set in the constructor and never replaced. If the key's account takes real code, withdrawals fail: users lose them, the key does not lose, and callers cannot make it vouch. It is locked with no ETH; the owner can unlock.

## Evidence

- The [verified source](https://etherscan.io/address/0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2#code) compares the recovered address with the stored key (lines 242-245) and requires a registered caller (line 247).
- The [same source](https://etherscan.io/address/0x6c9b9166ebb363339ec0cc9951b1bb277a38bec2#code) sets the key in the constructor (line 87); no other function assigns it. An EIP-7702 delegation still works.
- The [key's address](https://etherscan.io/address/0x979330F7aaFd4e757066a70c4DbFAAC8423cF8b0) has no code at the block and is not a registered user here or in the old contract, so a registered user sends the call.

## Reviewer notes

### Mechanism

shareWithdraw (EEEMoney.sol lines 239-303) first checks hashComfirmation[_mrs[0]] is not used, then requires ecrecover(_mrs[0], _v, _mrs[1], _mrs[2]) == signature (lines 242-245). signature is written only in the constructor (line 87) from the _signature argument; no function in the verified source writes it, and the runtime code has no PUSH1 2 SSTORE sequence. It then requires users[msg.sender].isExist || syncIsExist(msg.sender) (line 247) and pays the caller, the caller's referer and ownerWallet. At the block the key is an EOA (no code, nonce 10) and is not a registered user in this contract or in the predecessor 0xE90606828f08FA31e97fC594EC549e6749732a90, so a registered user sends the call, not the key; the key's account cannot vouch in that transaction. Registered users lose their withdrawals and the key does not lose. Once the key's account has real code, the comparison fails for all calls.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 path: the only recovery is line 243, compared directly with the stored address; isValidSignature's selector is absent from the runtime code.
- Ruled out: the key cannot be replaced: read all 474 lines of the verified source; signature is assigned only in the constructor (line 87); the runtime code has no PUSH1 2 SSTORE sequence.
- Ruled out: the path is not closed for good: shareWithdraw has no lockStatus check; lockStatus gates only regUser and investOnShare; ownerWallet is a live EOA (nonce 15) and can call contractLock(false).
- Ruled out: the key cannot send the checking call: users(key).isExist and syncIsExist(key) are false at the block; the key has no code and nonce 10.
- Ruled out: the contract holds 0 ETH at the block while poolMoney is 2.875 ETH of accounting; ownerWallet can call failSafe; the payable fallback can receive ETH.
- Ruled out: not a proxy and no copies: the runtime code has no DELEGATECALL; the dossier lists no copies.
- Ruled out: no rated issue beside the notice: the ecrecover call forwards all available gas (no fixed amount), and the dossier has no replay.
- Ruled out: who holds the signing key is not shown by the source or the chain, so the action is left empty.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: unfixed no-vouch -> third-party (PQ-17 rulings #3442, #3437; #4368).
