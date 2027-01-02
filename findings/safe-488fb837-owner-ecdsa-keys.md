---
id: safe-488fb837-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of this 2-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x488fb8371ad8b20e39e3ce99d267e26c171b7d10"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x488fb8371ad8b20e39e3ce99d267e26c171b7d10#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 6344724
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  says: owner changes need a Safe transaction, so two owners approve them
  for: [action, justification]
- id: threshold
  call: "0x488fb8371ad8b20e39e3ce99d267e26c171b7d10"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x488fb8371ad8b20e39e3ce99d267e26c171b7d10"
  fn: "getOwners()(address[])"
  is: ["0x507a53048f93af5d20ae6709631af75a84d6ebbe", "0x35751c1deb98df74f823c2fd82111969f3fd920d", "0x13e72411da61ac0192b888f2abe16847523a47da"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x507a53048f93af5d20ae6709631af75a84d6ebbe"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x35751c1deb98df74f823c2fd82111969f3fd920d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x13e72411da61ac0192b888f2abe16847523a47da"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x488fb8371ad8b20e39e3ce99d267e26c171b7d10"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x488fb8371ad8b20e39e3ce99d267e26c171b7d10"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x488fb8371ad8b20e39e3ce99d267e26c171b7d10"
  fn: "nonce()(uint256)"
  is: 87
  says: "the Safe has run 87 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x488fb8371ad8b20e39e3ce99d267e26c171b7d10"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x488fb8371ad8b20e39e3ce99d267e26c171b7d10"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  fn: "balanceOf(address)(uint256)"
  args: ["0x488fb8371ad8b20e39e3ce99d267e26c171b7d10"]
  is: 4317607029906813035475
  says: "the Safe holds 4,318 aEthwstETH"
  for: [what, evidence-3]
- id: taken
  call: "0x488fb8371ad8b20e39e3ce99d267e26c171b7d10"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000075076ac704d67a91e9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082e17befc0890caf2255c9805430be35ee9068233d1318375e469f3a8d4a8e0dc700cc131af15abae0fe599d375e05fdfddab792dd8e352a97864c774c008d68191cabe734daee49bdfb085eb1dabf9900b2d407126bebb86438558023fa890d56b324c9666824a360d8a2454c94d4fe0826634a5790efea9758b4f417f6fc31850f1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x488fb8371ad8b20e39e3ce99d267e26c171b7d10":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 2,159 of the aEthwstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x488fb8371ad8b20e39e3ce99d267e26c171b7d10"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000075076ac704d67a91e9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082e17befc0890caf2255c9805430be35ee9068233d1318375e469f3a8d4a8e0dc700cc131af15abae0fe599d375e05fdfddab792dd8e352a97864c774c008d68191cabe734daee49bdfb085eb1dabf9900b2d407126bebb86438558023fa890d56b324c9666824a360d8a2454c94d4fe0826634a5790efea9758b4f417f6fc31850f1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x488fb8371ad8b20e39e3ce99d267e26c171b7d10"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000075076ac704d67a91e9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082e17befc0890caf2255c9805430be35ee9068233d1318375e469f3a8d4a8e0dc700cc131af15abae0fe599d375e05fdfddab792dd8e352a97864c774c008d68191cabe734daee49bdfb085eb1dabf9900b2d407126bebb86438558023fa890d56b324c9666824a360d8a2454c94d4fe0826634a5790efea9758b4f417f6fc31850f1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x488fb8371ad8b20e39e3ce99d267e26c171b7d10":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x488fb8371ad8b20e39e3ce99d267e26c171b7d10"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000507a53048f93af5d20ae6709631af75a84d6ebbe000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x488fb8371ad8b20e39e3ce99d267e26c171b7d10"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x488fb8371ad8b20e39e3ce99d267e26c171b7d10"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000507a53048f93af5d20ae6709631af75a84d6ebbe000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x488fb8371ad8b20e39e3ce99d267e26c171b7d10"]
  is: [829930553201165, 205169176931243, 450475960097677, 8200, 7900, 3316984860026129695]
  says: "Aave counts $8.3M of this Safe's deposits and $2.1M of its debt"
  for: [what, justification, notes]
- id: validators
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/validators/488fb837.tsv"
  says: "the Safe's 1 active validator at the block, with 434 ETH; the credentials name this Safe"
  for: [what, evidence-3, notes]
- id: beacon-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  says: "the chain names the same beacon block as the validators' record"
  for: [notes]
- id: exits-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/exits-all.txt"
  says: "two test keys order its validator to exit, then send away the ETH and the stake; with one key fewer it is refused"
  for: [what, evidence-3, notes]
- id: exits-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/All.t.sol"
  says: "the test behind that output"
  for: [notes]
- id: exit-queue
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/README.md"
  says: "how long exits and merges wait, by the consensus spec and the exits scheduled at the block"
  for: [what, notes]
- id: held-today
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/98167a8c6cc62f9a84cdd898d841d091996e0f12/safe-owner-payments/held-today/shares.tsv"
  says: "the owners' share of what this Safe holds now: 95.7%, 96.0% and 95.7%"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c2d6-4cac-74ca-a8a6-c5a00e618e71, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run clean: ECDSA owners, a test key set moves the funds, owners can swap in contract signers: class (a), MEDIUM."
  claims: "2aa3f11a4cfb6cede2710bdb991ce8dbd0ba12aa06539b0435395fb8a4600fd0"
- who: "skylenet:T-01a2c2d6-4cac-74ca-a8a6-c5a00e618e71, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run clean: ECDSA owners, a test key set moves the funds, owners can swap in contract signers: class (a), MEDIUM."
  claims: "2cc0e670a7e2a48163252281209278d3e6ba956246f123473f87c54c9bbee472"
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 29 checks re-run ok: 2-of-3 plain-key Safe, 1 validator (433.69 ETH) with credentials to the Safe, exit run, 4,318 aEthwstETH and Aave debt backed."
  claims: "7faa5dfe824bf5840bfcf2e73673e57a30a0bb08b708b3e3cb82d5b16c97ace2"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Safe 1.3.0 (legacy check), owners, threshold 2, 4,318 aEthwstETH against $2.05M Aave debt and the validator record hold; mixed follows the replay: owners 95.7-96.0% today."
  claims: "a4c01fb620b9a693332c3f8640379e1ca69175f9e9284e19ada1e2d761ca814e"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Sentence matches the row (0.9574/0.9603/0.9573 = 95.7, 96.0, 95.7%); untied 4% under all three, so mixed holds; other-accounts $0.9M equals 0.3+0.6; nothing else changed."
  claims: "18c117dc4503d71fe8730cf152595bf7a9fd6396add1b526983311b68b197bba"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $6,344,724 equals the tool's figure (verify --value, deposits net of debt); Aave $8.3M of deposits less $2.1M debt is $6.2M, as the card says; changed sentences match; nothing else changed."
  claims: "227a7acd7c1a23172809938bb6dd7289fd4df4f060b4fb203d5a78cf040f0a24"
related: []
---

## What happens

This Safe obeys two of its three owners, all ECDSA keys. A quantum attacker who derives two takes what it holds, above all 4,318 aEthwstETH less the $2.1M it owes Aave. It can also order the Safe's validator to exit, and its 434 ETH arrives three to five weeks later.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x488fb8371ad8b20e39e3ce99d267e26c171b7d10#readProxyContract) needs two of its three owners, none with code. On a fork, two test keys also order [its validator](https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/exits-all.txt) to exit; [its withdrawals](https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/validators/488fb837.tsv) pay out to this Safe.
- In a simulation, two test keys in the owners' places make the Safe send 2,159 [aEthwstETH](https://etherscan.io/address/0x0b925ed163218f6662a35e0f0371ac234f9e9371?a=0x488fb8371ad8b20e39e3ce99d267e26c171b7d10) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

The Safe is also the withdrawal address of a validator. A withdrawal address can order an exit without the validator's key (EIP-7002). The exits already scheduled fill about 20 days, then come a fixed delay of 1.1 days and up to about six days until the sweep pays it out. The wait is no defence: nothing in the spec undoes an accepted exit, and the attacker holds the Safe when the ETH arrives.

What the beacon chain does with the order follows from its spec and wasn't run.

### Checks

- `value.usd` doesn't count the 433.69 ETH in validators (census ruling on #209, 2026-12-31).
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 77.80 ETH + 3 priced tokens = $6,344,724, of it $6,223,236 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- Aave counts $8.3M of deposits against $2.1M of debt, so $6.2M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from an index of the chain up to block 26,738,500, not re-run here. It covers every transfer of ETH and of about 280 priced tokens into or out of the Safe, and what a protocol paid straight to an owner in the Safe's own transactions. 0xf0e2c7e7, an owner before, left $5.9M. Other accounts left $0.9M, and nothing shows whose that is. Of what it holds now, 95.7%, 96.0% and 95.7% is the owners', by three accountings: in proportion, newest money first, and owners' withdrawals from their own part (held-today). So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` figures counted again by full address and with about 280 tokens (#6709); `mixed` holds.
- 2026-12-31: `whose` kept: 0xba5012c5 and 0xa1ba2632 left out of the owners' side, because less than half of the ETH a signer ran the Safe with was theirs (#6921).
- 2026-12-31: the validators' stake added (#6709).
- 2027-01-01: the owners' share of today's holdings added, by the census's rulings on #6921; `mixed` stands.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
