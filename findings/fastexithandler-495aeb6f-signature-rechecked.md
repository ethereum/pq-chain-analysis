---
id: fastexithandler-495aeb6f-signature-rechecked
format: 2
title: Leap exit challenges fail for signers whose accounts take real code
status: confirmed
severity: LOW
justification: Dormant today; a multisig-owned governance admin can upgrade it, so a simple update fixes it.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x495aeb6fd65d39aa49482a938b85f7a70b075750'
  name: FastExitHandler
  code: verified
  code_url: https://etherscan.io/address/0x07658107cf02559a307cca6f2e63991387d479c3#code
  proxy_of: '0x07658107cf02559a307cca6f2e63991387d479c3'
  copies: 1
  upgradeable: 'yes'
  admin: '0x17bcf59d273f7c58735ed80ea001a69f80df92fc'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-loss
action: Change challengeExit before any upgrade lets exits start again, so a signer whose account takes real code
  cannot shield a false exit.
evidence_level: source
checks:
- id: impl
  call: '0x495aeb6fd65d39aa49482a938b85f7a70b075750'
  fn: implementation()(address)
  is: '0x07658107Cf02559a307cCA6F2E63991387D479C3'
  says: the proxy runs the FastExitHandler implementation whose source is read here
  from: '0x17Bcf59D273f7c58735ed80Ea001a69f80DF92fc'
  for:
  - notes
- id: q0
  call: '0x495aeb6fd65d39aa49482a938b85f7a70b075750'
  fn: tokens(uint16)(address,uint256)
  args:
  - '0'
  is:
  - '0x78230E69d6e6449dB1E11904e0bD81C018454d7A'
  - '0'
  says: the queue of exits for color 0 (LEAP) holds 0 exits
  for:
  - evidence-2
  - what
- id: q1
  call: '0x495aeb6fd65d39aa49482a938b85f7a70b075750'
  fn: tokens(uint16)(address,uint256)
  args:
  - '1'
  is:
  - '0x89d24A6b4CcB1B6fAA2625fE562bDD9a23260359'
  - '0'
  says: the queue of exits for color 1 holds 0 exits
  for:
  - evidence-2
  - what
- id: q2
  call: '0x495aeb6fd65d39aa49482a938b85f7a70b075750'
  fn: tokens(uint16)(address,uint256)
  args:
  - '2'
  is:
  - '0xF5DCe57282A584D2746FaF1593d3121Fcac444dC'
  - '0'
  says: the queue of exits for color 2 (cDAI) holds 0 exits
  for:
  - evidence-2
  - what
- id: ntokens
  call: '0x495aeb6fd65d39aa49482a938b85f7a70b075750'
  fn: erc20TokenCount()(uint16)
  is: '3'
  says: three fungible token colors are registered (0, 1, 2)
  for:
  - what
- id: nft
  call: '0x495aeb6fd65d39aa49482a938b85f7a70b075750'
  fn: nftTokenCount()(uint16)
  is: '0'
  says: no ERC-721 token color is registered
  for:
  - what
- id: nst
  call: '0x495aeb6fd65d39aa49482a938b85f7a70b075750'
  fn: nstTokenCount()(uint16)
  is: '0'
  says: no ERC-1948 token color is registered
  for:
  - what
- id: challenge-sig
  source: '0x07658107cf02559a307cca6f2e63991387d479c3'
  file: FastExitHandler.sol
  line: 1600
  has: require(exitMapping[utxoId].owner == signer, "signer does not match");
  says: challengeExit compares the recovered signer with the exit's owner
  for:
  - action
  - evidence-1
  - what
- id: challenge-needs-exit
  source: '0x07658107cf02559a307cca6f2e63991387d479c3'
  file: FastExitHandler.sol
  line: 1629
  has: require(exitMapping[utxoId].amount > 0, "exit not found");
  says: challengeExit reverts unless an exit is stored for the UTXO
  for:
  - what
- id: start-exit
  source: '0x07658107cf02559a307cca6f2e63991387d479c3'
  file: FastExitHandler.sol
  lines:
  - 1714
  - 1716
  has: revert("not implemented");
  says: startExit reverts
  for:
  - evidence-2
  - justification
  - what
- id: start-deposit
  source: '0x07658107cf02559a307cca6f2e63991387d479c3'
  file: FastExitHandler.sol
  lines:
  - 1718
  - 1720
  has: revert("not implemented");
  says: startDepositExit reverts
  for:
  - evidence-2
  - what
- id: enqueue-exit
  source: '0x07658107cf02559a307cca6f2e63991387d479c3'
  file: FastExitHandler.sol
  line: 1411
  has: tokens[out.color].insert(priority);
  says: an exit enters the queue only in startExit (shadowed by the reverting override)
  for:
  - what
- id: enqueue-deposit
  source: '0x07658107cf02559a307cca6f2e63991387d479c3'
  file: FastExitHandler.sol
  line: 1454
  has: tokens[deposit.color].insert(priority);
  says: the only other place an exit enters the queue is startDepositExit (shadowed by the reverting override)
  for:
  - what
- id: admin
  call: '0x495aeb6fd65d39aa49482a938b85f7a70b075750'
  fn: admin()(address)
  is: '0x17Bcf59D273f7C58735ed80Ea001a69f80DF92fc'
  says: the proxy's admin, which alone can upgrade it, is the MinGov governance contract
  from: '0x17Bcf59D273f7c58735ed80Ea001a69f80DF92fc'
  for:
  - justification
  - what
- id: owner
  call: '0x17bcf59d273f7c58735ed80ea001a69f80df92fc'
  fn: owner()(address)
  is: '0xC5cDcD5470AEf35fC33BDDff3f8eCeC027F95B1d'
  says: the governance contract's owner, the only account that can propose an upgrade, is the multisig wallet 0xC5cD…5B1d
  for:
  - justification
  - what
- id: owner-code
  code: '0xc5cdcd5470aef35fc33bddff3f8ecec027f95b1d'
  is: contract
  says: the owner is a contract, not a bare key
  for:
  - justification
- id: delay
  call: '0x17bcf59d273f7c58735ed80ea001a69f80df92fc'
  fn: proposalTime()(uint256)
  is: '604800'
  says: a proposal waits 604,800 seconds (7 days) before it can run
  for:
  - evidence-3
  - what
- id: propose
  source: '0x495aeb6fd65d39aa49482a938b85f7a70b075750'
  file: MinGov.sol
  line: 466
  has: function propose(address _subject, bytes memory _msgData) public onlyOwner {
  says: only the owner proposes an action on a proxy
  for:
  - evidence-3
  - what
- id: finalize
  source: '0x495aeb6fd65d39aa49482a938b85f7a70b075750'
  file: MinGov.sol
  lines:
  - 500
  - 502
  has: if (sig == 0x8f283970||sig == 0x3659cfe6||sig == 0x983b2d56) {
  says: once the delay has passed, finalize calls upgradeTo (0x3659cfe6) on the proxy
  for:
  - action
  - evidence-3
  - what
- id: upgrade
  source: '0x495aeb6fd65d39aa49482a938b85f7a70b075750'
  file: MinGov.sol
  line: 363
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy's admin can switch its implementation
  for:
  - action
  - justification
  - what
- id: owner-multisig
  call: '0xc5cdcd5470aef35fc33bddff3f8ecec027f95b1d'
  fn: required()(uint256)
  is: '2'
  says: the owner wallet needs 2 of its owners to confirm a transaction
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-15
reviews:
- who: r-495aeb6f, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: the link and label ''admin contract'' point at 0x495aeb6f (the exit-handler proxy);
    the admin is MinGov 0x17Bcf59D...; also the author''s ''owner'' check says the owner is ''this address'' while
    it is 0xC5cd (a 2-of-3 MultiSigWallet); justification: ''multisig-owned'' has no check of its own (owner-code
    proves only a contract); add a required()=2 call on 0xC5cd (the card was edited after this answer)'
- who: reader-123, the reader who settled the row (also its author)
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Leap''s FastExitHandler (behind proxy 0x495aeb6f, implementation 0x07658107) judges a challenge to
    an exit by recovering the spender with ecrecover and requiring the exit''s owner (challengeExit). If that owner''s
    account takes real code, a false exit could no longer be challenged: PQ-15, LOW as the study had it. The path
    is dormant, not closed: all three exit queues are empty and this implementation''s startExit and startDepositExit
    revert, but the proxy''s admin, MinGov (owned by a 2-of-3 multisig wallet, 7-day proposal delay), can upgrade
    to code that starts exits (rule 7). A simple update by a live admin fixes it, and nothing is at stake while
    dormant. The first author''s removal was sent back for this; the second refuter''s two objections were corrected
    by the reader: Evidence-3 now links MinGov (0x17bcf59d), not the proxy, and the owner''s 2-of-3 threshold is
    backed by a check.'
- who: "reader-123"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: challengeExit ecrecovers the spender and requires owner==signer (FastExitHandler.sol:1594-1600); queues empty, startExit/startDepositExit revert, MinGov upgrade after 7 days: dormant as stated."
  claims: "be8fd27f0f50ac11b5e324ed8ed007de5413ad58217dcfe4cf9bed3a4e2b35ed"
related: []
---

## What happens

Leap's exit handler judges a challenge to an exit by recovering the signer of the spending transaction. No exit is open and starting one reverts, so it is dormant. Its governance admin can upgrade it; an exit by a signer whose account took real code could then no longer be challenged.

## Evidence

- [challengeExit](https://etherscan.io/address/0x07658107cf02559a307cca6f2e63991387d479c3#code) recovers the spender with ecrecover and requires it to equal the exit's owner.
- [startExit and startDepositExit](https://etherscan.io/address/0x07658107cf02559a307cca6f2e63991387d479c3#code) revert, and the exit queues are empty.
- The [admin contract](https://etherscan.io/address/0x17bcf59d273f7c58735ed80ea001a69f80df92fc#code) runs an upgrade its owner proposed, 7 days later.

## Reviewer notes

### Mechanism

challengeExit (FastExitHandler.sol, lines 1556-1636) takes the transaction that spends an exiting output, recovers its signer with ecrecover and requires it to equal the exit's owner; otherwise it reverts with 'signer does not match'. Under EIP-8151 an owner whose account has real code recovers nothing, so the challenge reverts and the exit stands. Exits enter the queues only in startExit and startDepositExit (lines 1411, 1454), which the FastExitHandler overrides to revert. At the block the three ERC-20 queues are empty and no ERC-721 or ERC-1948 color exists. The proxy's admin is the MinGov contract; its owner proposes upgradeTo and anyone can run it after the 7-day delay, so the path can reopen with new code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the signed path is not closed for good: the proxy's admin can upgrade it to code that starts exits, so the card states it as dormant.
- Ruled out: an ERC-1271 path for signers with code: challengeExit has none (lines 1590-1602).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
