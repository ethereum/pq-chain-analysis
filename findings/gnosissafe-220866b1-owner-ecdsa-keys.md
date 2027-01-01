---
id: gnosissafe-220866b1-owner-ecdsa-keys
format: 2
title: Safe multisig whose six owners all approve with ECDSA keys
status: candidate
severity: MEDIUM
justification: Four forged owner keys move everything; the fix needs the owners to swap in post-quantum signers.
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-12-29
block: 26738500
contract:
  address: '0x220866b1a2219f40e72f5c628b65d54268ca3a9d'
  name: GnosisSafe
  code: verified
  code_url: https://etherscan.io/address/0x34cfac646f301356faa8b21e94227e3583fe3f5f#code
  proxy_of: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 343759892
  basis: held
activity: {}
impact: funds-loss
action: Replace each owner with swapOwner by a post-quantum signer contract that answers the legacy isValidSignature(bytes,bytes).
evidence_level: executed
checks:
- id: exec
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 797
  - 800
  has: checkSignatures(txHash, txHashData, signatures, true);
  says: execTransaction checks the owners' signatures before executing the call
  for:
  - what
- id: ecdsa
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 911
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an owner's approval is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-prefixed
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 908
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: an eth_sign approval is also recovered with ECDSA
  for:
  - evidence-1
  - what
- id: owner-match
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 913
  - 916
  has: currentOwner > lastOwner && owners[currentOwner] != address(0)
  says: each recovered address must be a distinct owner
  for:
  - evidence-1
  - justification
  - what
- id: legacy-magic
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 583
  has: EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: a contract owner must answer the legacy ERC-1271 magic value 0x20c13b0b
  for:
  - action
  - evidence-3
- id: legacy-bytes
  bytecode: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  has: 20c13b0b
  says: the singleton's code holds the legacy isValidSignature(bytes,bytes) selector and magic value
  for:
  - action
  - evidence-3
- id: no-final
  selector: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the singleton's code never uses the final ERC-1271 selector 0x1626ba7e
  for:
  - action
  - evidence-3
- id: approve
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 950
  - 954
  has: approvedHashes[msg.sender][hashToApprove] = 1;
  says: an owner can approve a transaction hash by calling approveHash from its own account
  for:
  - notes
- id: approve-sender
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 901
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0
  says: an approved hash or the owner's own call counts as that owner's approval, with no signature recovered
  for:
  - notes
- id: master
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 27
  - 33
  has: masterCopy = _masterCopy;
  says: changeMasterCopy replaces the code address the proxy runs
  for:
  - upgradeable
- id: master-auth
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 27
  - 29
  has: authorized
  says: changeMasterCopy carries the authorized modifier, so only a Safe transaction the owners approve can call
    it
  for:
  - upgradeable
- id: proxy-delegate
  source: '0x220866b1a2219f40e72f5c628b65d54268ca3a9d'
  file: Proxy.sol
  lines:
  - 28
  - 35
  has: delegatecall(gas, masterCopy
  says: the proxy runs the code at the address stored in slot 0
  for:
  - proxy_of
  - upgradeable
- id: erc1271
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 895
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner's approval is asked through ERC-1271
  for:
  - action
  - evidence-3
- id: swap
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 392
  - 408
  has: owners[prevOwner] = newOwner;
  says: swapOwner replaces an owner with a new address
  for:
  - action
  - evidence-3
  - justification
- id: self-only
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 392
  - 394
  has: authorized
  says: swapOwner carries the authorized modifier
  for:
  - action
  - evidence-3
  - justification
- id: authorized
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 7
  has: require(msg.sender == address(this)
  says: the authorized modifier admits only the Safe itself, so a transaction the owners approve
  for:
  - action
  - evidence-3
  - justification
  - upgradeable
- id: threshold
  call: '0x220866b1a2219f40e72f5c628b65d54268ca3a9d'
  fn: getThreshold()(uint256)
  is: 4
  says: four owner approvals are needed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owners
  call: '0x220866b1a2219f40e72f5c628b65d54268ca3a9d'
  fn: getOwners()(address[])
  is:
  - '0xd8da6bf26964af9d7eed9e03e53415d37aa96045'
  - '0xb1edfe0273e46d4368e8032408cc87d3ed86ce36'
  - '0x97adc5f09e167127e40004b6a8b5742fc336ae28'
  - '0xbf6d39a24b0c416fda5c487bb6a563928b34ba7d'
  - '0x1affd7e547ed7a464b81ea423cf6defa5047ea66'
  - '0x4e5c743a824595c249f85d6807ac5e397cd8df1b'
  says: the Safe has six owners
  for:
  - evidence-2
  - what
- id: no-modules
  call: '0x220866b1a2219f40e72f5c628b65d54268ca3a9d'
  fn: getModules()(address[])
  is: []
  says: no module is enabled
  for:
  - evidence-2
  - what
- id: owner1
  code: '0xd8da6bf26964af9d7eed9e03e53415d37aa96045'
  is: delegation
  target: '0x5a7fc11397e9a8ad41bf10bf13f22b0a63f96f6d'
  says: this owner has an EIP-7702 delegation, so it is still controlled by its ECDSA key
  for:
  - evidence-2
  - what
- id: owner2
  code: '0xb1edfe0273e46d4368e8032408cc87d3ed86ce36'
  is: empty
  says: this owner has no code
  for:
  - evidence-2
  - what
- id: owner3
  code: '0x97adc5f09e167127e40004b6a8b5742fc336ae28'
  is: empty
  says: this owner has no code
  for:
  - evidence-2
  - what
- id: owner4
  code: '0xbf6d39a24b0c416fda5c487bb6a563928b34ba7d'
  is: empty
  says: this owner has no code
  for:
  - evidence-2
  - what
- id: owner5
  code: '0x1affd7e547ed7a464b81ea423cf6defa5047ea66'
  is: empty
  says: this owner has no code
  for:
  - evidence-2
  - what
- id: owner6
  code: '0x4e5c743a824595c249f85d6807ac5e397cd8df1b'
  is: empty
  says: this owner has no code
  for:
  - evidence-2
  - what
- id: singleton
  storage: '0x220866b1a2219f40e72f5c628b65d54268ca3a9d'
  slot: 0
  is: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  says: the proxy runs the Safe 1.1.1 singleton
  for:
  - proxy_of
  - upgradeable
- id: in-use
  call: '0x220866b1a2219f40e72f5c628b65d54268ca3a9d'
  fn: nonce()(uint256)
  is: 20
  says: the Safe has executed 20 transactions
  for:
  - notes
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x220866b1a2219f40e72f5c628b65d54268ca3a9d"]
  is: "224223257540588280552032"
  says: "the Safe holds 224,223 ETH"
  for: [what, notes]
- id: validators
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/validators/220866b1.tsv"
  says: "the Safe's 218 active validators at the block, with 6,978 ETH; the credentials name this Safe"
  for: [what, evidence-3, notes]
- id: beacon-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  says: "the chain names the same beacon block as the validators' record"
  for: [notes]
- id: exits-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/exits-all.txt"
  says: "four test keys order all 218 validators to exit, then send away the ETH and the stake; with one key fewer it is refused"
  for: [what, evidence-3, notes]
- id: exits-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/All.t.sol"
  says: "the test behind that output"
  for: [notes]
- id: merge-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/output.txt"
  says: "four test keys order one of its validators merged into another wallet's validator, and the request goes out"
  for: [notes]
- id: exit-queue
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/README.md"
  says: "how long exits and merges wait, by the consensus spec and the exits scheduled at the block"
  for: [what, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review04)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
- study: eip-8151-impact
  who: Claude (source of 1.3.0 read, two real transactions replayed four ways; not reviewed by a person)
  date: 2026-11-19
  by: ai-assisted
  verdict: confirmed
  rating: ''
  pattern: PQ-12
reviews:
- who: r-220866b1, the row's refuter
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  note: 'agree: none that break the card; cold read: the card never says whose money the $404.6M is (whose left
    empty)'
- who: claude-main, the reader who settled the row (also its author)
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: Kev''s first-study finding, MEDIUM candidate (PQ-12): a 4-of-6 Safe 1.1.1 (224,221 ETH, about $404.6M)
    whose owners are ECDSA keys (one with an EIP-7702 delegation, still ECDSA); no module. Fix: swapOwner to post-quantum
    signer contracts with real code that answer the legacy isValidSignature(bytes,bytes) (0x20c13b0b; the final
    selector is absent), not a singleton swap alone (Claude''s action fix after the refuter). whose not established
    (question kept). Two refuters agree on the final card; Claude read the sheet.'
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at block 26,738,500: Safe 1.1.1 proxy, 4-of-6 ECDSA owners, no modules, 224,223 ETH held, 218 validators; exits run recorded."
  claims: "4428edd0bcea691e8591f2ed13a8eaf6aab4fd9bef9787eb0efdc1999b43c9fe"
related: []
---

## What happens

This Safe runs what four of its six owners approve, all with ECDSA keys. A quantum attacker who derives four of them takes all it holds, above all 224,223 ETH. It can also order the Safe's validators to exit, and their 6,978 ETH then arrives in the Safe three to five weeks later.

## Evidence

- [checkSignatures](https://etherscan.io/address/0x34cfac646f301356faa8b21e94227e3583fe3f5f#code) recovers each owner's approval with ECDSA and matches it against the owner list.
- [The Safe](https://etherscan.io/address/0x220866b1a2219f40e72f5c628b65d54268ca3a9d#readProxyContract) needs 4 of 6 owners; all six are ECDSA keys and no module is enabled.
- The [active validators](https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/validators/220866b1.tsv) pay out to this Safe. On a fork, four test keys in the owners' places order [all 218](https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/exits-all.txt) to exit; with one key fewer it's refused.

## Reviewer notes

### Mechanism

execTransaction (GnosisSafe.sol 774-800) hashes the transaction with the nonce and calls checkSignatures (849-919), which walks threshold-many 65-byte slots. v == 0: the owner named in r is asked through isValidSignature (ERC-1271, legacy bytes form, line 895). v == 1: the owner named in r is msg.sender or has called approveHash (901). v > 30: ecrecover of the eth_sign hash (908). Otherwise ecrecover(dataHash, v, r, s) (911). Each result must be an owner in ascending order (913-916). With threshold 4 met, execute runs any call or delegatecall from the Safe. Owners, threshold and the singleton change only through the Safe calling itself (authorized, line 7: swapOwner 392, addOwnerWithThreshold, removeOwner, changeThreshold, changeMasterCopy 27-33), so the same four approvals are needed. At the block: proxy slot 0 is the 1.1.1 singleton 0x34cfac64, threshold 4, six owners: 0xd8da6bf2 carries an EIP-7702 delegation to 0x5a7fc113 (still an ECDSA key), the other five have no code. getModules is empty, so no module can execute without owner approval. A CRQC that recovers four owner keys signs a transaction that moves everything or replaces the owners.

The Safe is also the withdrawal address of 218 validators. A withdrawal address can order an exit without the validator's key (EIP-7002). The exits already scheduled fill about 20 days, this Safe's own take 0.1 more at 256 ETH an epoch, then come a fixed delay of 1.1 days and up to about six days until the sweep pays it out. The wait is no defence: nothing in the spec undoes an accepted exit, and the attacker holds the Safe when the ETH arrives.

The Safe can also order the stake merged into a validator of the attacker's (EIP-7251), and then it never passes through the Safe. An order for one of its validators ran on a fork. What the beacon chain does with either order follows from its spec and wasn't run.

### Checks

- `value.usd` doesn't count the 6,977.57 ETH in validators (census ruling on #209, 2026-12-31).
- Header facts: this address alone, at block 26,738,500.
- Ruled out: an ERC-1271 owner already: none of the six owners has real code (five have none, one has an EIP-7702 delegation, which is still its ECDSA key).
- Ruled out: a module that executes without owner approvals: getModules returns an empty list; Safe 1.1.1 has no guard.
- Ruled out: a singleton not in use: this proxy holds its own state (nonce 20, threshold 4, slot 0 the 1.1.1 singleton) and its own funds.

### Questions

- Whose money is it, the stake included (a team treasury, an exchange's reserve, users' deposits)? No read at the block shows it, so whose is left empty.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: the validators' stake added, and every state read again at block 26,738,500 (#6709).
