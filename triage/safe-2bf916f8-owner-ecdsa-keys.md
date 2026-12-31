---
id: safe-2bf916f8-owner-ecdsa-keys
format: 2
title: Two forged owner keys take this Safe's ETH and its validators' stake
status: candidate
severity: MEDIUM
justification: Two forged owner keys take its ETH and its validators' stake; the owners can swap in post-quantum signers.
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-12-29
block: 26738500
contract:
  address: '0x2bf916f8169ed2a77324d3e168284fc252ae4087'
  name: Safe
  code: verified
  code_url: https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code
  proxy_of: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  copies: 1
value:
  usd: 289213679
  whose:
  basis: escrow
activity:
  txs_90d: 1476
impact: funds-loss
action: Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers ERC-1271 isValidSignature(bytes32,bytes).
evidence_level: executed
checks:
- id: version
  call: '0x2bf916f8169ed2a77324d3e168284fc252ae4087'
  fn: VERSION()(string)
  is: 1.5.0
  says: the Safe answers version 1.5.0
  for:
  - evidence-2
- id: singleton
  storage: '0x2bf916f8169ed2a77324d3e168284fc252ae4087'
  slot: '0x0'
  is: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  says: the proxy's slot 0 holds the Safe 1.5.0 singleton
  for:
  - evidence-2
- id: threshold
  call: '0x2bf916f8169ed2a77324d3e168284fc252ae4087'
  fn: getThreshold()(uint256)
  is: 2
  says: two owner approvals run a transaction
  for:
  - evidence-2
  - justification
  - what
- id: owners
  call: '0x2bf916f8169ed2a77324d3e168284fc252ae4087'
  fn: getOwners()(address[])
  is:
  - '0x2b6c7dd3aeb3a9793151156ad124368b58891af2'
  - '0x7b904b0ebbdeac5798c4207d8eb838568feee40f'
  - '0xb0555c4c2f8ad5a562a69f217598eee0585cc8d3'
  - '0xdf69ab7105b93c6db657cd314b10d89a5b3bd017'
  says: the Safe has four owners
  for:
  - evidence-2
  - what
- id: nonce-safe
  call: '0x2bf916f8169ed2a77324d3e168284fc252ae4087'
  fn: nonce()(uint256)
  is: 50
  says: the Safe has executed 50 owner-approved transactions
  for:
  - notes
- id: guard
  storage: '0x2bf916f8169ed2a77324d3e168284fc252ae4087'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: 0
  says: no transaction guard is set
  for:
  - evidence-2
  - what
- id: module-guard
  storage: '0x2bf916f8169ed2a77324d3e168284fc252ae4087'
  slot: '0xb104e0b93118902c651344349b610029d694cfdec91c589c91ebafbcd0289947'
  is: 0
  says: no module guard is set
  for:
  - notes
- id: modules
  call: '0x2bf916f8169ed2a77324d3e168284fc252ae4087'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  is:
  - - '0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
  - '0x0000000000000000000000000000000000000001'
  says: one module is enabled, the AllowanceModule
  for:
  - notes
- id: code-1
  code: '0x2b6c7dd3aeb3a9793151156ad124368b58891af2'
  is: empty
  says: owner 0x2b6c… has no code
  for:
  - evidence-2
  - what
- id: code-2
  code: '0x7b904b0ebbdeac5798c4207d8eb838568feee40f'
  is: empty
  says: owner 0x7b90… has no code
  for:
  - evidence-2
  - what
- id: code-3
  code: '0xb0555c4c2f8ad5a562a69f217598eee0585cc8d3'
  is: empty
  says: owner 0xb055… has no code
  for:
  - evidence-2
  - what
- id: code-4
  code: '0xdf69ab7105b93c6db657cd314b10d89a5b3bd017'
  is: empty
  says: owner 0xdf69… has no code
  for:
  - evidence-2
  - what
- id: nonce-1
  nonce: '0x2b6c7dd3aeb3a9793151156ad124368b58891af2'
  is: 19
  says: owner 0x2b6c… has sent transactions, so its public key is on-chain
  for:
  - what
- id: nonce-2
  nonce: '0x7b904b0ebbdeac5798c4207d8eb838568feee40f'
  is: 28
  says: owner 0x7b90… has sent transactions, so its public key is on-chain
  for:
  - what
- id: nonce-3
  nonce: '0xb0555c4c2f8ad5a562a69f217598eee0585cc8d3'
  is: 89
  says: owner 0xb055… has sent transactions, so its public key is on-chain
  for:
  - what
- id: nonce-4
  nonce: '0xdf69ab7105b93c6db657cd314b10d89a5b3bd017'
  is: 58
  says: owner 0xdf69… has sent transactions, so its public key is on-chain
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2bf916f8169ed2a77324d3e168284fc252ae4087'
  is: '31668614264387834862371'
  says: the Safe holds 31,668.61 ETH
  for:
  - what
- id: exec
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 147
  has: checkSignatures(msg.sender, txHash, signatures);
  says: execTransaction checks the owners' signatures over the transaction hash
  for:
  - justification
  - what
- id: exec-call
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 180
  has: success = execute(to, value, data, operation,
  says: then it executes whatever call or delegatecall the owners signed
  for:
  - what
- id: ecdsa
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 336
  has: currentOwner = ecrecover(dataHash, uint8(v), r, s);
  says: an owner's signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ethsign
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 332
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: an eth_sign signature is recovered with ECDSA too
  for:
  - evidence-1
- id: isowner
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 338
  has: owners[currentOwner] == address(0)
  says: each recovered or named address must be an owner
  for:
  - evidence-1
  - what
- id: approve
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 328
  has: if (executor != currentOwner && approvedHashes[currentOwner][dataHash] == 0)
  says: an owner also counts if it sends the transaction or approved the hash on-chain
  for:
  - evidence-1
- id: erc1271
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 270
  has: ISignatureValidator(owner).isValidSignature(dataHash, contractSignature) != EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes32,bytes) with the full signature
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
- id: magic
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 7
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x1626ba7e;
  says: the answer it wants is the final ERC-1271 magic value
  for:
  - action
  - evidence-3
- id: magic-code
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 631626ba7e
  says: the singleton's code holds the final ERC-1271 selector
  for:
  - action
  - evidence-3
- id: legacy-absent
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 20c13b0b
  absent: true
  says: the singleton's code does not hold the legacy isValidSignature(bytes,bytes) value
  for:
  - action
- id: swap
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  lines:
  - 90
  - 102
  has: owners[newOwner] = owners[oldOwner]; owners[prevOwner] = newOwner; owners[oldOwner] = address(0);
  says: swapOwner puts a new owner in place of an old one
  for:
  - action
  - evidence-3
  - justification
- id: swap-auth
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  line: 90
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public override authorized
  says: swapOwner is authorized only
  for:
  - notes
- id: self
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/common/SelfAuthorized.sol
  line: 12
  has: if (msg.sender != address(this)) revertWithError("GS031");
  says: authorized functions run only when the Safe calls itself, that is through an owner-approved transaction
  for:
  - action
  - evidence-3
  - justification
- id: swap-tx
  tx: '0x18dd460ec50cfe328016066abbf789c4acecfd0e086ba5d48dc69bd1a6058b06'
  to: '0x2bf916f8169ed2a77324d3e168284fc252ae4087'
  ok: true
  says: the owners' swapOwner transaction went to this Safe and succeeded
  for:
  - notes
- id: validators
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/validators/2bf916f8.tsv"
  says: "the Safe's validators at the block: 5,894 active ones with 188,645 ETH, and 1,009 with 32,294 ETH already leaving"
  for: [what, evidence-3, justification, notes]
- id: beacon-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  says: "the chain names the same beacon block as the validators' record"
  for: [notes]
- id: exits-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/exits-all.txt"
  says: "two test keys order all 5,894 validators to exit, then send away the ETH and the stake; with one key fewer it is refused"
  for: [what, evidence-3, justification, notes]
- id: exits-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/All.t.sol"
  says: "the test behind that output"
  for: [notes]
- id: merge-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/output.txt"
  says: "two test keys order one of its validators merged into another wallet's validator, and the request goes out"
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
- who: r-2bf916f8, the row's refuter
  date: 2026-11-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: raised the Safe''s enabled AllowanceModule as a way for funds to leave without the
    owners'' threshold; checked afterwards, it is the stock module paying the allowances the owners set, as they
    configured it; whose: not established; from the card alone a reader cannot tell whose money is at stake (open,
    not shown wrong)'
- who: claude-main, the reader who settled the row
  date: 2026-11-22
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: A Safe 1.5.0 proxy, 2 of 4 owners, all four code-less keys that have sent transactions; no transaction
    guard; 27,027 ETH at the block. MEDIUM, PQ-12: two forged owner keys move everything; the owners can replace
    a key with swapOwner by a signer contract answering isValidSignature(bytes32,bytes), and a real swapOwner shows
    that path in use. Author A-2bf916f8. Refuter R-2bf916f8 found every statement, the rating and the action to
    hold, and disagreed on two points the reader settles without changing the card: (1) the enabled AllowanceModule,
    which pays only allowances the owners set; (2) whose funds are not established: true, and
    the header says so, as on the other Safe cards. The enabled AllowanceModule is named in ruled_out and has its
    own rows.'
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: two owner approvals run a transaction, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "44ca617a021e52264cbad5c20dd25a471cd6c0c59917e519db4511f27bae8f45"
related: []
---

## What happens

This Safe obeys two of its four owners, all ECDSA keys. A quantum attacker who derives two of them takes the 31,669 ETH it holds. It can also order the Safe's validators to exit, and their 188,645 ETH then arrives in the Safe three to five weeks later. Another 32,294 ETH is already on its way there.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x2bf916f8169ed2a77324d3e168284fc252ae4087) runs version 1.5.0, needs two of four owners and has no transaction guard. None of the four has code.
- On a fork, two test keys in the owners' places order [all 5,894 active validators](https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/exits-all.txt) to exit; with one key it's refused. These are [the validators](https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/validators/2bf916f8.tsv) whose withdrawals go to this Safe.

## Reviewer notes

### Mechanism

The proxy delegates to the Safe 1.5.0 singleton (slot 0). execTransaction (Safe.sol 115-212) checks the owners' signatures over the transaction hash (line 147), then executes the call or delegatecall the owners signed (line 180); no guard is set. checkNSignatures (287-341) asks isValidSignature(bytes32,bytes) only of an owner that is a contract (line 270); otherwise it recovers the address with ecrecover (line 336), which must be an owner (line 338). All four owners are plain ECDSA keys, so two recovered keys run any call.

The Safe is also the withdrawal address of 6,903 validators. A withdrawal address can order an exit without the validator's key (EIP-7002). The exits already scheduled fill about 20 days, this Safe's own take 3.3 more at 256 ETH an epoch, then come a fixed delay of 1.1 days and up to about six days until the sweep pays it out. The wait is no defence: nothing in the spec undoes an accepted exit, and the attacker holds the Safe when the ETH arrives.

The Safe can also order the stake merged into a validator of the attacker's (EIP-7251), and then it never passes through the Safe. An order for one of its validators ran on a fork. What the beacon chain does with either order follows from its spec and wasn't run.

### Checks

- Header facts: this address alone, at block 26,738,500. `value.usd` is the stake the run orders out, 188,644.56 ETH at $1,533.11 (census ruling on #209, 2026-12-31). The Safe itself holds 31,668.61 ETH. The validators were read at epoch 499,359, state root 0x2f2fad061f610da6cc20d0c6aa7e5dea3ae8419b6f9cab85fae02665b1e79a22.
- Ruled out: a dead setter: tx 0x18dd460e… called swapOwner on this Safe and replaced one owner, so the path is live.
- Ruled out: AllowanceModule 0xcfbfac74… is enabled with 15 delegates; it moves funds under allowances the owners set, by its own signature check, a separate path.
- Whose money: read from Etherscan's full lists up to block 26,738,500 and from 32 of the 74 transactions that made its validators, not re-run here. No owner's own money is shown.

### Questions

- Whose money is it? Owner 0xb0555c4c made 4,546 of the 5,262 deposits read. It had received about 345,000 ETH for them: 195,000 from 0x7d6149ad, 100,000 from 0x469f1ea7 and 50,000 from 0xa77fe459. 0xd656374c, no owner now, made 694 with 50,000 ETH from another account. The Safe later sent that owner about 48,000 ETH, and at least 44,000 went on to 0x7d6149ad. Nothing shows who these accounts are.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: the validators' stake added, and every state read again at block 26,738,500; the card had 27,027 ETH at block 26,438,999 (#6709).
- 2026-12-31: `whose` left open and the card back to a candidate, by the census's ruling on #6709: the stake passed through an owner (#6921).
- 2026-12-31: epoch and state root of the validator reading named (#6964).
