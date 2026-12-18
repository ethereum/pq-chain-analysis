---
id: ownedupgradeabilityproxy-d2cda9e3-signed-shortcut-lost
format: 2
title: This deposit proxy's gasless calls stop for an account that takes real code
status: candidate
severity: INFORMATIONAL
justification: The gasless path recovers the signer with ecrecover, which stops for real code; the direct call stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd2cda9e32a0ff3806a171a5fe3ff0435b513339a'
  name: OwnedUpgradeabilityProxy
  code: verified
  code_url: https://etherscan.io/address/0x07de8e4a2490bc3611dd395239a466dda2aca90b#code
  proxy_of: '0x07de8e4a2490bc3611dd395239a466dda2aca90b'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2ee7b8901c45217809ed8a6de5e9a378eb3a71c4'
value:
  usd: 8
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Move the spotter's gasless batch calls to direct calls before that account takes real code, or have the
  contract's owner set a new spotter.
evidence_level: source
checks:
- id: impl-call
  call: '0xd2cda9e32a0ff3806a171a5fe3ff0435b513339a'
  fn: implementation()(address)
  is: '0x07de8e4a2490bc3611dd395239a466dda2aca90b'
  says: the code this address runs at the block is named by its implementation()
  for:
  - evidence-1
  - proxy_of
  - upgradeable
- id: impl-slot
  storage: '0xd2cda9e32a0ff3806a171a5fe3ff0435b513339a'
  slot: '0xf968882b178b4a61d620bde63916829c95f3e1b54eb01ef03837ff1b870f4076'
  is: '0x00000000000000000000000007de8e4a2490bc3611dd395239a466dda2aca90b'
  says: the proxy's custom implementation slot names the same code
  for:
  - proxy_of
- id: src-upgrade
  source: '0xd2cda9e32a0ff3806a171a5fe3ff0435b513339a'
  file: upg.sol
  line: 94
  has: function upgradeTo(address newImplementation) public onlyProxyOwner
  says: the proxy owner can point the proxy at new code
  for:
  - upgradeable
- id: proxy-owner
  call: '0xd2cda9e32a0ff3806a171a5fe3ff0435b513339a'
  fn: proxyOwner()(address)
  is: '0x2ee7b8901c45217809ed8a6de5e9a378eb3a71c4'
  says: the proxy's upgrade owner at the block
  for:
  - admin
- id: owner-key
  code: '0x2ee7b8901c45217809ed8a6de5e9a378eb3a71c4'
  is: empty
  says: the upgrade owner is a plain key account
  for:
  - admin
- id: maintenance-off
  call: '0xd2cda9e32a0ff3806a171a5fe3ff0435b513339a'
  fn: maintenance()(bool)
  is: false
  says: the proxy is not in maintenance, so every caller reaches its fallback
  for:
  - notes
- id: impl-code
  code: '0x07de8e4a2490bc3611dd395239a466dda2aca90b'
  is: contract
  bytes: 12241
  says: the implementation address runs 12,241 bytes of contract code at the block
  for:
  - notes
- id: sel-execmt
  selector: '0x07de8e4a2490bc3611dd395239a466dda2aca90b'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the code that runs carries the gasless entry's selector
  for:
  - notes
- id: sel-batch
  selector: '0x07de8e4a2490bc3611dd395239a466dda2aca90b'
  fn: spottingInBatch((address,address,address,bool,string,string)[])
  says: the code that runs carries the batch move's selector
  for:
  - notes
- id: sel-deposit
  selector: '0x07de8e4a2490bc3611dd395239a466dda2aca90b'
  fn: deposit(uint256,address)
  says: the code that runs carries the deposit selector
  for:
  - notes
- id: no-erc1271
  selector: '0x07de8e4a2490bc3611dd395239a466dda2aca90b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer's account the ERC-1271 question
  for:
  - notes
- id: gas-forward
  bytecode: '0x07de8e4a2490bc3611dd395239a466dda2aca90b'
  has: 5afa
  says: the code's single static call is preceded by the GAS opcode, so the recovery gets the call's remaining gas
  for:
  - notes
- id: src-execmt
  source: '0x07de8e4a2490bc3611dd395239a466dda2aca90b'
  file: lock.sol
  lines:
  - 652
  - 660
  has: require(verify(userAddress, nonces[userAddress], getChainID(), functionSignature, sigR, sigS, sigV)
  says: a relayer's call is accepted only when the signature recovers the named user
  for:
  - what
- id: src-recover
  source: '0x07de8e4a2490bc3611dd395239a466dda2aca90b'
  file: lock.sol
  lines:
  - 678
  - 681
  has: address signer = ecrecover(hash, sigV, sigR, sigS); require(signer != address(0), "Invalid signature"); return
    (owner == signer);
  says: the recovery is the plain ecrecover precompile call and must give the named user
  for:
  - evidence-1
  - justification
- id: src-relay
  source: '0x07de8e4a2490bc3611dd395239a466dda2aca90b'
  file: lock.sol
  line: 659
  has: (bool success, bytes memory returnData) = address(this).call(abi.encodePacked(functionSignature, userAddress));
  says: the signed function then runs on this same address with the user's address appended
  for:
  - evidence-1
  - what
- id: src-msgsender
  source: '0x07de8e4a2490bc3611dd395239a466dda2aca90b'
  file: lock.sol
  lines:
  - 684
  - 692
  has: sender := and(mload(add(array, index)), 0xffffffffffffffffffffffffffffffffffffffff)
  says: the inner call reads the appended address as the acting user
  for:
  - what
- id: src-deposit
  source: '0x07de8e4a2490bc3611dd395239a466dda2aca90b'
  file: lock.sol
  line: 777
  has: function deposit(uint256 _amount, address token) external payable
  says: deposit is a plain function anyone calls from their own account
  for:
  - evidence-3
  - what
- id: src-deposit-act
  source: '0x07de8e4a2490bc3611dd395239a466dda2aca90b'
  file: lock.sol
  lines:
  - 783
  - 785
  has: IERC20(token).transferFrom(_msgSender(), address(this), _amount);
  says: a deposit pulls the tokens of the account the code treats as the caller
  for:
  - what
- id: src-batch
  source: '0x07de8e4a2490bc3611dd395239a466dda2aca90b'
  file: lock.sol
  lines:
  - 810
  - 811
  has: require(isSpotter[_msgSender()], "Not a valid Spotter");
  says: the batch move accepts the spotter's own direct call, not only a signed one
  for:
  - action
  - justification
- id: src-addspotter
  source: '0x07de8e4a2490bc3611dd395239a466dda2aca90b'
  file: lock.sol
  lines:
  - 805
  - 806
  has: require(_msgSender() == owner);
  says: the contract's owner can set a new spotter, so the role is replaceable
  for:
  - action
- id: src-sweep
  source: '0x07de8e4a2490bc3611dd395239a466dda2aca90b'
  file: lock.sol
  line: 798
  has: owner.call{value:address(this).balance}("")
  says: the fee pool is paid to the contract's owner once it passes the threshold
  for:
  - notes
- id: owner-app
  storage: '0xd2cda9e32a0ff3806a171a5fe3ff0435b513339a'
  slot: 1
  is: '0x000000000000000000002ee7b8901c45217809ed8a6de5e9a378eb3a71c40001'
  says: 'the proxy''s state: initialized once, with the app owner''s address beside the flag'
  for:
  - notes
- id: nonce-spotter
  call: '0xd2cda9e32a0ff3806a171a5fe3ff0435b513339a'
  fn: getNonce(address)(uint256)
  args:
  - '0x827f6842584ee4555967661c2455dd72b1df5ce6'
  is: 27
  says: the spotter account signed 27 gasless calls through this contract
  for:
  - evidence-2
  - what
- id: nonce-owner
  call: '0xd2cda9e32a0ff3806a171a5fe3ff0435b513339a'
  fn: getNonce(address)(uint256)
  args:
  - '0x2ee7b8901c45217809ed8a6de5e9a378eb3a71c4'
  is: 0
  says: the contract's owner never signed a gasless call here
  for:
  - what
- id: nonce-dep1
  call: '0xd2cda9e32a0ff3806a171a5fe3ff0435b513339a'
  fn: getNonce(address)(uint256)
  args:
  - '0x48482e780028bd6e4f9bff43ebdb5c2e6ba61664'
  is: 0
  says: a depositor on record never signed a gasless call here
  for:
  - what
- id: is-spotter
  call: '0xd2cda9e32a0ff3806a171a5fe3ff0435b513339a'
  fn: isSpotter(address)(bool)
  args:
  - '0x827f6842584ee4555967661c2455dd72b1df5ce6'
  is: true
  says: that account is the spotter the batch function accepts
  for:
  - what
- id: spotter-key
  code: '0x827f6842584ee4555967661c2455dd72b1df5ce6'
  is: empty
  says: the spotter is a plain key account today
  for:
  - what
- id: tx-meta
  tx: '0xf3049b89cbebcb191c8f36e0e0de480285526f0893e53c06d75ae1e30ed0c347'
  to: '0xd2cda9e32a0ff3806a171a5fe3ff0435b513339a'
  ok: true
  says: a real relayer call ran the spotter's signed batch move in April 2023
  for:
  - evidence-2
- id: tx-deposit
  tx: '0x52d649306c8c4a3fbc21db3977ea9c87dfc3c475af3133fe296ac886bb0d49cd'
  to: '0xd2cda9e32a0ff3806a171a5fe3ff0435b513339a'
  ok: true
  says: a real deposit the user made directly from their own account in April 2023
  for:
  - evidence-3
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd2cda9e32a0ff3806a171a5fe3ff0435b513339a'
  is: 3907310691331800
  says: the proxy holds about 0.0039 ETH at the block
  for:
  - whose
- id: fees-collected
  call: '0xd2cda9e32a0ff3806a171a5fe3ff0435b513339a'
  fn: feesCollected()(uint256)
  is: 3907310691331800
  says: the whole ETH balance is the fee accounting the code pays to the contract's owner
  for:
  - whose
- id: fees-threshold
  call: '0xd2cda9e32a0ff3806a171a5fe3ff0435b513339a'
  fn: collectedFeesThreshold()(uint256)
  is: 10000000000000000
  says: the fee sweep starts at 0.01 ETH, not yet reached
  for:
  - whose
- id: usdt-balance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd2cda9e32a0ff3806a171a5fe3ff0435b513339a'
  is: 1001000
  says: the proxy holds 1.001 USDT, its one priced token
  for:
  - notes
- id: claim-4848
  call: '0xd2cda9e32a0ff3806a171a5fe3ff0435b513339a'
  fn: multipleToken(address,address)(uint256)
  args:
  - '0x48482e780028bd6e4f9bff43ebdb5c2e6ba61664'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: 0
  says: one depositor on record holds no recorded claim at the block
  for:
  - whose
- id: claim-80d5
  call: '0xd2cda9e32a0ff3806a171a5fe3ff0435b513339a'
  fn: multipleToken(address,address)(uint256)
  args:
  - '0x80d534460d2227a59050ffb88d7133c2da60cec0'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: 0
  says: another depositor on record holds no recorded claim
  for:
  - whose
- id: claim-045e
  call: '0xd2cda9e32a0ff3806a171a5fe3ff0435b513339a'
  fn: multipleToken(address,address)(uint256)
  args:
  - '0x045e071bb0f42812453a7392cf96ec13f27b3dde'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: 0
  says: another depositor on record holds no recorded claim
  for:
  - whose
- id: claim-8df7
  call: '0xd2cda9e32a0ff3806a171a5fe3ff0435b513339a'
  fn: multipleToken(address,address)(uint256)
  args:
  - '0x8df7b32a30c78a7d4dbff6dc23a234e4666bfa7f'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: 0
  says: another depositor on record holds no recorded claim
  for:
  - whose
- id: claim-f5f8
  call: '0xd2cda9e32a0ff3806a171a5fe3ff0435b513339a'
  fn: multipleToken(address,address)(uint256)
  args:
  - '0xf5f89aec5b0a642f1101239db6acac948502cdb3'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: 0
  says: another depositor on record holds no recorded claim
  for:
  - whose
- id: claim-94f6
  call: '0xd2cda9e32a0ff3806a171a5fe3ff0435b513339a'
  fn: multipleToken(address,address)(uint256)
  args:
  - '0x94f6731d3fb8121d1351afb9abbf076a291024b3'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: 0
  says: another depositor on record holds no recorded claim
  for:
  - whose
- id: claim-404c
  call: '0xd2cda9e32a0ff3806a171a5fe3ff0435b513339a'
  fn: multipleToken(address,address)(uint256)
  args:
  - '0x404c2218e364bb88f628cf056c2ab93db6108b29'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: 0
  says: another depositor on record holds no recorded claim
  for:
  - whose
- id: impl-state
  storage: '0x07de8e4a2490bc3611dd395239a466dda2aca90b'
  slot: 1
  is: 0
  says: the implementation address itself was never initialized
  for:
  - notes
- id: impl-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x07de8e4a2490bc3611dd395239a466dda2aca90b'
  is: 0
  says: the implementation address itself holds no ETH
  for:
  - notes
- id: meta-count
  logs: '0xd2cda9e32a0ff3806a171a5fe3ff0435b513339a'
  topic: '0x5845892132946850460bff5a0083f71031bc5bf9aadcd40f1de79423eac9b10b'
  from: 16833607
  to: 26438999
  count: 27
  says: 'the complete gasless-call record: 27 calls, the last in block 17,058,983'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-d2cda9e3, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: What happens: the card never states the dormancy - its complete record of gasless calls, batch
    moves and deposits ends at blocks 17,058,978-983 in April 2023 (meta-count, deposit-count, spot-count), none
    since, and the owner key is live (owner-txc2) - so it should say its last recorded use is April 2023 and not
    speak as if the gasless flow were running today. (the card was edited after this answer)'
- who: reader-48, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OwnedUpgradeabilityProxy over implementation 0x07de8e4a (verified on Blockscout, not Sourcify):
    the gasless executeMetaTransaction recovers the user''s signature with plain ecrecover (all gas, no ERC-1271
    ask) and the only signed user on record is the spotter; deposit and the spotter''s own batch call stay direct,
    so nothing locks. INFORMATIONAL PQ-19 notice, not LOW. Dormant: the complete event record (27 gasless calls,
    27 batch moves, 17 deposits) ends in April 2023 and the owner keys are live, which the refuter''s objection
    added to the card along with a whole-life logs check; no depositor''s claim stands against the 1.001 USDT residue.
    Bytecode-level evidence and two open questions (who deposited, which team) keep it a candidate. Refuter''s objection
    resolved by the dormancy statement; no other corrections.'
- who: "reader-48"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the gasless path recovers with plain ecrecover, the whole-life log count shows only the spotter signed and its last call was April 2023, and the direct deposit path stays open so nothing locks"
  claims: "270393e7b288abf4d7d639542e7c4c61536d797b7ac7808558609334ead4e5e8"
related: []
---

## What happens

A relayer can run this contract's functions for a user, recovering their ecrecover signature as them. On record only the spotter signed these calls, the last in April 2023; if that account takes real code, they fail and it must call directly. Deposits are direct calls; nothing is locked.

## Evidence

- [The code the proxy runs](https://eth.blockscout.com/address/0x07de8e4a2490bc3611dd395239a466dda2aca90b) recovers the user's signature with ecrecover, then runs the signed function as that user.
- [A relayer's call](https://etherscan.io/tx/0xf3049b89cbebcb191c8f36e0e0de480285526f0893e53c06d75ae1e30ed0c347) ran a batch move the spotter signed; its counter at the block reads 27.
- [A depositor's direct deposit](https://etherscan.io/tx/0x52d649306c8c4a3fbc21db3977ea9c87dfc3c475af3133fe296ac886bb0d49cd) needed no relayer: plain calls from the user's own account work.

## Reviewer notes

### Mechanism

OwnedUpgradeabilityProxy (upg.sol) delegates every non-admin call to the implementation its getter and its custom slot name (verified source lock.sol, matching the deployed bytecode's selectors). executeMetaTransaction (lines 652-660) hashes keccak256(nonce, this, chainId, functionSignature) behind the "\x19Ethereum Signed Message:\n32" prefix, recovers with the ecrecover builtin and requires the result to equal userAddress; the nonce rises and address(this) is called with the signed calldata plus userAddress appended, which _msgSender() (lines 684-692) reads back, so deposit, addSpotter and spottingInBatch act for that user. The owner functions compare raw msg.sender and never had a meta path; addSpotter takes _msgSender() == owner, and the app owner is 0x2ee7b8901c45217809ed8a6de5e9a378eb3a71c4 (proxy slot 1, packed with the one-time initialize flag; it also holds the proxy upgrade key and created the implementation). All 27 meta calls on record, all in April 2023, were signed by the spotter through relayers; all 17 deposits on record were direct calls. Nothing has called since in the explorer's list; both owner keys are plain accounts, so the paths can restart.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount for the recovery does not apply: the recovery is the Solidity ecrecover builtin, and the code's one static call is preceded by the GAS opcode, so it gets the call's remaining gas; nothing here fails before anyone migrates.
- Ruled out: A signature another party holds and the contract re-checks later does not apply: the signature is verified inside the call that uses it, and the per-user nonce stops re-use; nothing signed is stored for a later check.
- Ruled out: No ERC-1271 ask stands beside the recovery: the code carries neither the final nor the legacy account-signature selector, so an account with real code is refused, not asked.
- Ruled out: No user exit rests on a signature: depositors have no withdrawal at all - deposits leave only when a spotter calls the batch function, and the spotter can call it directly from its own account.
- Ruled out: The implementation address itself is not in use: it was never initialized (its one-time flag and its state words are zero) and holds no ETH, so only proxies run its code; this card is the proxy.
- Ruled out: A sender-gas-limit issue does not apply: no failing transaction is cited, the study's tables list no replay for this address, and the recovery gets the call's remaining gas.

### Questions

- Who sent the 1.001 USDT it holds: no depositor on record has a claim against it, and the transfers that would name the sender are logs this review could not read.
- Which team runs it: the verified source names it only 'Lock'; nothing names a project on chain or in the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
