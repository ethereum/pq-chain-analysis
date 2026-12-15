---
id: exchangev3-9c07a721-proof-signatures
format: 2
title: "A quantum attacker can withdraw DeGate users' funds by forging their EdDSA keys"
status: confirmed
severity: "MEDIUM"
justification: "Users' EdDSA keys are posted in block data; a forged block pays their balances out, and a timelocked upgrade fixes it."
category: "quantum-exposure"
pattern: PQ-27
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x9c07a72177c5a05410ca338823e790876e79d73b"
  name: "ExchangeV3"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9c07a72177c5a05410ca338823e790876e79d73b#code
  proxy_of: "0xc56c1dfe64d21a345e3a3c715ffca1c6450b964b"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x0d2ec0a5858730e7d49f5b4ae6f2c665e46c1d9d"
value:
  usd: 126
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: "funds-loss"
action: "Upgrade the exchange to stop accepting blocks, or to a post-quantum signature in its circuit, through the timelock."
evidence_level: "source"
checks:
- id: 'submit-owner'
  source: '0xc56c1dfe64d21a345e3a3c715ffca1c6450b964b'
  file: 'contracts/core/impl/ExchangeV3.sol'
  lines: [342, 346]
  has: 'function submitBlocks(ExchangeData.Block[] calldata blocks) external override nonReentrant onlyOwner'
  says: 'only the exchange owner submits blocks'
  for: [what, evidence-1, notes]
- id: 'submit-mode'
  source: '0xc56c1dfe64d21a345e3a3c715ffca1c6450b964b'
  file: 'contracts/core/impl/libexchange/ExchangeBlocks.sol'
  line: 52
  has: 'require(!S.isInWithdrawalMode(), "INVALID_MODE");'
  says: 'block submission refuses only withdrawal mode'
  for: [what, evidence-1]
- id: 'submit-verify'
  source: '0xc56c1dfe64d21a345e3a3c715ffca1c6450b964b'
  file: 'contracts/core/impl/libexchange/ExchangeBlocks.sol'
  line: 64
  has: 'verifyBlocks(S, blocks, publicDataHashes);'
  says: 'submitted blocks are accepted when their proofs verify'
  for: [what, evidence-1]
- id: 'shutdown'
  call: '0x9c07a72177c5a05410ca338823e790876e79d73b'
  fn: 'isShutdown()(bool)'
  is: true
  says: 'the exchange is shut down at the block'
  for: [what, notes]
- id: 'not-withdrawal-mode'
  call: '0x9c07a72177c5a05410ca338823e790876e79d73b'
  fn: 'isInWithdrawalMode()(bool)'
  is: false
  says: 'it is not in withdrawal mode, so blocks are still accepted'
  for: [what, evidence-1, justification]
- id: 'no-forced-request'
  call: '0x9c07a72177c5a05410ca338823e790876e79d73b'
  fn: 'getNumAvailableForcedSlots()(uint256)'
  is: 1000000
  says: 'no forced withdrawal request is open, so withdrawal mode cannot start'
  for: [what, notes]
- id: 'withdraw-offchain-sig'
  source: '0xc56c1dfe64d21a345e3a3c715ffca1c6450b964b'
  file: 'contracts/core/impl/libtransactions/WithdrawTransaction.sol'
  lines: [108, 109]
  has: 'if (withdrawal.withdrawalType == 0) { // Signature checked offchain, nothing to do'
  says: 'a type-0 withdrawal is authorised only by the signature checked in the proof'
  for: [what, notes]
- id: 'withdraw-to'
  source: '0xc56c1dfe64d21a345e3a3c715ffca1c6450b964b'
  file: 'contracts/core/impl/libtransactions/WithdrawTransaction.sol'
  line: 98
  has: 'withdrawal.to = auxData.to;'
  says: 'the recipient comes from the block''s auxiliary data'
  for: [notes]
- id: 'deposit-contract'
  call: '0x9c07a72177c5a05410ca338823e790876e79d73b'
  fn: 'getDepositContract()(address)'
  is: '0x54d7ae423edb07282645e740c046b9373970a168'
  says: 'the deposit contract that holds the users'' funds'
  for: [what, notes]
- id: 'withdraw-from-deposit'
  source: '0xc56c1dfe64d21a345e3a3c715ffca1c6450b964b'
  file: 'contracts/core/impl/libexchange/ExchangeWithdrawals.sol'
  line: 272
  has: 'try S.depositContract.withdraw{gas: gasLimit}(from, to, token, amount) {'
  says: 'a withdrawal is paid by the deposit contract'
  for: [what, notes]
- id: 'key-in-block'
  source: '0xc56c1dfe64d21a345e3a3c715ffca1c6450b964b'
  file: 'contracts/core/impl/libtransactions/AccountUpdateTransaction.sol'
  line: 100
  has: 'accountUpdate.publicKey = data.toUintUnsafe(_offset);'
  says: 'an account update''s block data carries the full public key'
  for: [what, evidence-3, justification]
- id: 'sig-in-circuit'
  ref: 'https://github.com/degatedev/protocols/blob/5b6ceefffa6b8636fbdbaa22e1680026ffa6e692/packages/loopring_v3/circuit/Circuits/UniversalCircuit.h#L685-L701'
  says: 'the block circuit verifies each transaction''s EdDSA signature with the account''s public key'
  for: [what, evidence-2, justification]
- id: 'owner-submitter-gate'
  source: '0x9b93e47b7f61ad1358bd47cd01206708e85ae5ed'
  file: 'contracts/aux/access/LoopringIOExchangeOwner.sol'
  line: 99
  has: 'hasAccessTo(msg.sender, SUBMITBLOCKS_SELECTOR) || open,'
  says: 'the exchange owner submits blocks only for granted submitters unless open is set'
  for: [what, notes]
- id: 'owner-not-open'
  call: '0x9b93e47b7f61ad1358bd47cd01206708e85ae5ed'
  fn: 'open()(bool)'
  is: false
  says: 'block submission is not open to anyone'
  for: [what, notes]
- id: 'io-owner'
  call: '0x9b93e47b7f61ad1358bd47cd01206708e85ae5ed'
  fn: 'owner()(address)'
  is: '0x2028834b2c0a36a918c10937eea71be4f932da52'
  says: 'the exchange owner contract is owned by the multisig'
  for: [notes, justification, action]
- id: 'submitter-granted'
  call: '0x9b93e47b7f61ad1358bd47cd01206708e85ae5ed'
  fn: 'hasAccessTo(address,bytes4)(bool)'
  args: ['0x4e3fe240b50a445fc6137a6363ac3593af173b8a', '0x53228430']
  is: true
  says: 'one address holds the submitBlocks permission at the block'
  for: [what, notes]
- id: 'submitter-plain'
  code: '0x4e3fe240b50a445fc6137a6363ac3593af173b8a'
  is: 'empty'
  says: 'the granted submitter is a plain key'
  for: [what, notes]
- id: 'submitter-signed'
  nonce: '0x4e3fe240b50a445fc6137a6363ac3593af173b8a'
  min: 1
  says: 'it has sent transactions, so its public key is known'
  for: [what, notes]
- id: 'exchange-owner'
  call: '0x9c07a72177c5a05410ca338823e790876e79d73b'
  fn: 'owner()(address)'
  is: '0x9b93e47b7f61ad1358bd47cd01206708e85ae5ed'
  says: 'the exchange owner is LoopringIOExchangeOwner'
  for: [notes]
- id: 'proxy-owner'
  storage: '0x9c07a72177c5a05410ca338823e790876e79d73b'
  slot: '0x337c729c04082e3bdd94ba7d2b5a8a642f3a138702366a91707825373a2029ba'
  is: '0x0000000000000000000000000d2ec0a5858730e7d49f5b4ae6f2c665e46c1d9d'
  says: 'the proxy owner, who can upgrade, is the timelock'
  for: [upgradeable, admin, justification, action]
- id: 'proxy-upgrade'
  source: '0x9c07a72177c5a05410ca338823e790876e79d73b'
  file: 'contracts/thirdparty/proxies/OwnedUpgradabilityProxy.sol'
  line: 74
  has: 'function upgradeTo(address implementation) public onlyProxyOwner {'
  says: 'the proxy owner can replace the implementation'
  for: [upgradeable, justification, action]
- id: 'timelock-admin'
  call: '0x0d2ec0a5858730e7d49f5b4ae6f2c665e46c1d9d'
  fn: 'admin()(address)'
  is: '0x2028834b2c0a36a918c10937eea71be4f932da52'
  says: 'the timelock''s admin is a multisig'
  for: [justification, action]
- id: 'timelock-delay'
  call: '0x0d2ec0a5858730e7d49f5b4ae6f2c665e46c1d9d'
  fn: 'delay()(uint256)'
  is: 3888000
  says: 'an upgrade waits 45 days'
  for: [justification]
- id: 'multisig-required'
  call: '0x2028834b2c0a36a918c10937eea71be4f932da52'
  fn: 'required()(uint256)'
  is: 4
  says: 'the multisig needs four signers'
  for: [justification, action]
- id: 'multisig-owners'
  call: '0x2028834b2c0a36a918c10937eea71be4f932da52'
  fn: 'getOwners()(address[])'
  is: ['0xf5020adf433645c451a4809eac0d6f680709f11b', '0xed530f3b8675b0a576daae64c004676c65368dfd', '0xb7093fc2d926adde48122b70991fe68374879adf', '0xc715b8501039d3514787dc55bc09f89c293351e9', '0x6ef4e54e049a5fffb629063d3a9ee38ac27551c8', '0x3cd51a933b0803ddccdf985a7c71c1c7357fe9eb']
  says: 'the multisig has six owners'
  for: [justification]
- id: 'deposit-fee-stays'
  source: '0xc56c1dfe64d21a345e3a3c715ffca1c6450b964b'
  file: 'contracts/core/impl/libexchange/ExchangeDeposits.sol'
  lines: [74, 79]
  has: 'S.depositContract.deposit{value: ethAmountToDeposit}('
  says: 'a deposit''s ETH goes to the deposit contract, less the fee that stays here'
  for: [whose, notes]
sources:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a27964-ffe6-74f6-82ea-ff154a3bdd79, DeepSeek"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: blocks are accepted in shutdown, the granted submitter and the multisig owner are plain keys, a type-0 withdrawal is authorised only inside the proof, and the 45-day timelock upgrade is live."
  claims: "0fa2b0aff0eea6d00219991297d17094bdaf7e1d3b7e56bf19b03557d90c2f27"
related:
- loopringioexchangeowner-9b93e47b-signed-shortcut-lost
- rollupprocessorv3-ff1f2b4a-proof-signatures
---

## What happens

DeGate pays withdrawals in blocks whose proof it verifies; the proof checks each user's EdDSA signature by the key account updates post in block data. It is shut down but still takes blocks. A quantum attacker with a user's key and a block submitter's key withdraws that user's balance.

## Evidence

- [submitBlocks](https://etherscan.io/address/0xc56c1dfe64d21a345e3a3c715ffca1c6450b964b#code) takes the owner's blocks in shutdown, refusing only withdrawal mode, and verifies their proofs.
- The [circuit](https://github.com/degatedev/protocols/blob/5b6ceefffa6b8636fbdbaa22e1680026ffa6e692/packages/loopring_v3/circuit/Circuits/UniversalCircuit.h#L685-L701) checks each transaction's EdDSA signature by the account's public key.
- An [account update](https://etherscan.io/address/0xc56c1dfe64d21a345e3a3c715ffca1c6450b964b#code) carries the account's full public key in the block data.

## Reviewer notes

### Mechanism

ExchangeV3.submitBlocks (lines 342-348) is onlyOwner; ExchangeBlocks.submitBlocks refuses only withdrawal mode (line 52), then verifies the block proofs (line 64). At the block isShutdown() is true and isInWithdrawalMode() false, so the owner can still submit blocks; withdrawal mode needs a forced request 15 days old (line 498) and none is open. A type-0 withdrawal is authorised only by its EdDSA signature inside the proof (WithdrawTransaction lines 108-109), and its recipient comes from the block's auxiliary data (lines 95-98). UniversalCircuit (lines 685-701) verifies each transaction's signature with the account's public key. Account keys are public: an account update carries the full key in the block data, calldata of submitBlocks (AccountUpdateTransaction line 100). The owner is LoopringIOExchangeOwner 0x9b93e47b, whose submitBlocks requires a granted submitter unless open is set (its line 99); open() is false. One address holds it at the block, 0x4e3fe240 (a plain key that has sent transactions), and the 4-of-6 multisig passes as the contract's owner. Withdrawals are paid by the deposit contract 0x54d7ae42, which receives deposits and holds the users' funds (ExchangeWithdrawals line 272); this address holds the fees it kept (ExchangeDeposits lines 74-79). A quantum attacker derives a user's key and a submitter's key, signs a withdrawal of the user's balance to its own address and submits the block; the honest proof of the forged signature verifies. The proxy owner is a 45-day timelock whose admin is a 4-of-6 multisig, which also owns the exchange owner.

### Checks

- eth_getCode at block 26,438,999: 1,516 bytes; ZeppelinOS implementation slot 0xc56c1dfe; EIP-1967 admin slot empty and no upgrade function in the implementation. Verified: OwnedUpgradabilityProxy, ExchangeV3.
- value at block 26,438,999: 0.07 ETH + 0 priced tokens = $126
- isShutdown() true, isInWithdrawalMode() false, getBlockHeight() 13,434, getNumAvailableForcedSlots() 1,000,000 (no forced request open).
- Proxy owner: the ZeppelinOS owner slot keccak256("org.zeppelinos.proxy.owner") holds Timelock 0x0d2ec0a5; admin() 0x2028834b (six owners, required 4), delay() 3,888,000 (45 days).
- LoopringIOExchangeOwner 0x9b93e47b: open() false, owner() 0x2028834b; the one granted submitter is 0x4e3fe240 (no code, nonce 8,427), and the multisig owner passes as owner.
- Circuit: degatedev/protocols at 5b6ceeff (head of degate_mainnet); no tag ties it to the deployed verifier.
- Value: the scaffold read the exchange only ($126), the fees it kept; the users' funds sit in the deposit contract 0x54d7ae42, which receives every deposit and pays every withdrawal.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-15: judgment written for issue #2818.
- 2026-12-15: checked for issue #2849: the submitter is 0x4e3fe240, the multisig owner also submits, withdrawal mode cannot start, and the timelocked upgrade is live.
