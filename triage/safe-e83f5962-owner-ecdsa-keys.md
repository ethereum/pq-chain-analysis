---
id: safe-e83f5962-owner-ecdsa-keys
format: 2
title: "One forged owner key can take the money of this 1-of-1 Safe"
status: candidate
severity: MEDIUM
justification: "One forged owner key moves what it holds; its owner can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xe83f596297dc4ebbd97e7e17843716103cddbdf6"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe83f596297dc4ebbd97e7e17843716103cddbdf6#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 177593
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace the ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: checked
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: exec
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 203
  has: success = execute(to, value, data, operation,
  says: execTransaction then executes any call with any value
  for: [what, justification]
- id: ecdsa
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ordinary signature slot is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: owner-match
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 331
  has: owners[currentOwner] != address(0)
  says: the recovered address only has to be a current owner; the owner's account is not asked
  for: [what, evidence-1, justification]
- id: legacy-1271
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 315
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: legacy-magic
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the answer expected is the legacy magic 0x20c13b0b
  for: [action, notes]
- id: legacy-bytecode
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 6320c13b0b
  says: the singleton pushes the legacy selector 0x20c13b0b
  for: [action, notes]
- id: no-final-1271
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton
  for: [action, notes]
- id: swap
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized
  says: swapOwner replaces an owner, through a call by the Safe itself
  for: [action, justification]
- id: swap-set
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  lines:
  - 107
  - 109
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for: [action]
- id: self-call
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0xe83f596297dc4ebbd97e7e17843716103cddbdf6"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xe83f596297dc4ebbd97e7e17843716103cddbdf6"
  fn: "getOwners()(address[])"
  is: ["0x20811867707eb9f2c8a1b2bb8bae6ce3f9befbdd"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x20811867707eb9f2c8a1b2bb8bae6ce3f9befbdd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xe83f596297dc4ebbd97e7e17843716103cddbdf6"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xe83f596297dc4ebbd97e7e17843716103cddbdf6"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xe83f596297dc4ebbd97e7e17843716103cddbdf6"
  fn: "nonce()(uint256)"
  is: 80
  says: "the Safe has run 80 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xe83f596297dc4ebbd97e7e17843716103cddbdf6"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xe83f596297dc4ebbd97e7e17843716103cddbdf6"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xbdfa7b7893081b35fb54027489e2bc7a38275129"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe83f596297dc4ebbd97e7e17843716103cddbdf6"]
  is: 2106921518807112648010
  says: "the Safe holds 2,107 aEthweETH"
  for: [what, evidence-3]
- id: taken
  call: "0xe83f596297dc4ebbd97e7e17843716103cddbdf6"
  data: "0x6a761202000000000000000000000000bdfa7b7893081b35fb54027489e2bc7a382751290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000e9ea4faad0fede40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417d444ca6c04161c84e1e2031e2710c00b4bc88ac2ca36954ca539a8cce04d5f775c137c553838a6111d642b47ffbd5c8fbeb353045f9c0ef94aaa716860c35d01c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe83f596297dc4ebbd97e7e17843716103cddbdf6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 1.05 of the aEthweETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xe83f596297dc4ebbd97e7e17843716103cddbdf6"
  data: "0x6a761202000000000000000000000000bdfa7b7893081b35fb54027489e2bc7a382751290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000e9ea4faad0fede40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417d444ca6c04161c84e1e2031e2710c00b4bc88ac2ca36954ca539a8cce04d5f775c137c553838a6111d642b47ffbd5c8fbeb353045f9c0ef94aaa716860c35d01c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xe83f596297dc4ebbd97e7e17843716103cddbdf6"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000020811867707eb9f2c8a1b2bb8bae6ce3f9befbdd000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xe83f596297dc4ebbd97e7e17843716103cddbdf6"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xe83f596297dc4ebbd97e7e17843716103cddbdf6"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000020811867707eb9f2c8a1b2bb8bae6ce3f9befbdd000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xe83f596297dc4ebbd97e7e17843716103cddbdf6"]
  is: [359238640305884, 340972266819177, 0, 9500, 9300, 1000892862854368886]
  says: "Aave counts $3.6M of this Safe's deposits and $3.4M of its debt"
  for: [what, justification, notes]
- id: paid-by-owner-1
  logs: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000020811867707eb9f2c8a1b2bb8bae6ce3f9befbdd", "0x000000000000000000000000e83f596297dc4ebbd97e7e17843716103cddbdf6"]
  from: 24917981
  to: 24917981
  min: 1
  has: "00000000000000000000000000000000000000000000001b33b7034fff213be6"
  says: "the owner paid 502 aEthWETH into the Safe"
  for: [whose, notes]
- id: paid-by-owner-2
  logs: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000020811867707eb9f2c8a1b2bb8bae6ce3f9befbdd", "0x000000000000000000000000e83f596297dc4ebbd97e7e17843716103cddbdf6"]
  from: 24918118
  to: 24918118
  min: 1
  has: "000000000000000000000000000000000000000000000011b099871521780000"
  says: "the owner paid 326 aEthWETH into the Safe"
  for: [whose, notes]
- id: payer-paid-by-owner-1
  tx: "0x55303d23b742f521c371365e83bce26d3033e770264207c394469e1af0b217a9"
  to: "0xbd76f0a3d6b67ee6fa24ca99c17ea772887eca34"
  ok: true
  says: "before that, the owner sent 142 ETH into the paying Safe with this transaction"
  for: [whose, notes]
- id: payer-paid-by-owner-2
  tx: "0x508465062ee4db630744eae7d09d5173be0506c6ca9cc75f34af7aa0af29cade"
  to: "0xbd76f0a3d6b67ee6fa24ca99c17ea772887eca34"
  ok: true
  says: "before that, the owner sent 159 ETH into the paying Safe with this transaction"
  for: [whose, notes]
- id: paid-by-safe
  logs: "0xbdfa7b7893081b35fb54027489e2bc7a38275129"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000bd76f0a3d6b67ee6fa24ca99c17ea772887eca34", "0x000000000000000000000000e83f596297dc4ebbd97e7e17843716103cddbdf6"]
  from: 24904768
  to: 24904768
  min: 1
  has: "00000000000000000000000000000000000000000000003d2bb21e9d93893c8d"
  says: "the Safe 0xbd76f0a3 paid 1,128 aEthweETH into this one"
  for: [whose, notes]
- id: payer-owner-then
  call: "0xbd76f0a3d6b67ee6fa24ca99c17ea772887eca34"
  fn: "getOwners()(address[])"
  is: ["0x20811867707eb9f2c8a1b2bb8bae6ce3f9befbdd"]
  at: 24904768
  says: "the paying Safe 0xbd76f0a3 had this one owner when that payment was made"
  for: [whose, notes]
- id: payer-threshold-then
  call: "0xbd76f0a3d6b67ee6fa24ca99c17ea772887eca34"
  fn: "getThreshold()(uint256)"
  is: 1
  at: 24904768
  says: "the paying Safe 0xbd76f0a3 needed one signature then"
  for: [whose, notes]
- id: own-owner-then
  call: "0xe83f596297dc4ebbd97e7e17843716103cddbdf6"
  fn: "getOwners()(address[])"
  is: ["0x20811867707eb9f2c8a1b2bb8bae6ce3f9befbdd"]
  at: 24904768
  says: "this Safe had this one owner when that payment was made"
  for: [whose, notes]
- id: own-threshold-then
  call: "0xe83f596297dc4ebbd97e7e17843716103cddbdf6"
  fn: "getThreshold()(uint256)"
  is: 1
  at: 24904768
  says: "this Safe needed one signature then"
  for: [whose, notes]
- id: monad-traders
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/4337c5d20df9cc16eaf1babd0b2e75ecaceaa932/safe-owner-payments/monad-traders/README.md"
  says: "who sent the owner's money from Monad, and the owner's share without what isn't his"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that its one owner signs, and that owner is an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 2,107 aEthweETH, less the $3.4M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xe83f596297dc4ebbd97e7e17843716103cddbdf6#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send 1.05 [aEthweETH](https://etherscan.io/address/0xbdfa7b7893081b35fb54027489e2bc7a38275129?a=0xe83f596297dc4ebbd97e7e17843716103cddbdf6) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0xe83f596297dc4ebbd97e7e17843716103cddbdf6: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $177,593, all of it on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- Aave counts $3.6M of deposits against $3.4M of debt, so $0.2M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. The owner paid in $8.7M and took out $8.7M. The Safe 0xbd76f0a3 paid in $1.9M; at that block it had the same one owner and a threshold of one (checks `payer-owner-then`, `payer-threshold-then`), so it is the owner's own account. The one plain account that ever paid into it is that owner, with $9.4M; the rest it received came from lending protocols it used. With it counted as the owner's, the owner paid in more than it took out, and nobody else paid in. But part of what he paid in had just come from trading accounts on Monad that sent him more than he had sent them (monad-traders). Without that part, his share of what the Safe holds is 92%, 92% and 92% by three counts. So part is his own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
- 2026-12-30: `whose` left open again: other accounts paid in too, or the payments cited no longer cover the balance after what left (#6709).
- 2026-12-31: `whose` settled as operator: the one other payer is a Safe with the same single owner, by the census's ruling on #6709.
- 2027-01-02: `whose` from operator to mixed: the senders of the owner's money were read on Monad (#6677). `value.usd` now counts deposits.
