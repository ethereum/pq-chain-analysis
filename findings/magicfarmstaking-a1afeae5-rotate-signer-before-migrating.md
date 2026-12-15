---
id: magicfarmstaking-a1afeae5-rotate-signer-before-migrating
format: 2
title: Staking pool refuses boosted stakes if its owner moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code, and it can hand ownership to another key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa1afeae52f055e11da2ac65a5f41a488c3f053f4'
  name: MagicFarmStaking
  code: verified
  code_url: https://etherscan.io/address/0x1e2b4523cb85e35bfbab2230c2d368e3440ff9c1#code
  proxy_of: '0x1e2b4523cb85e35bfbab2230c2d368e3440ff9c1'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd1f016cd55f44865d287070f82614a87be19dd45'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to a new key, or upgrade to a separate signer, before moving the owner's account to real
  code.
evidence_level: source
checks:
- id: ecdsa-owner
  source: '0x1e2b4523cb85e35bfbab2230c2d368e3440ff9c1'
  file: MagicFarmStaking.sol
  lines:
  - 2903
  - 2906
  has: return recover == owner();
  says: the signature is recovered with ECDSA and must come from owner()
  for:
  - evidence-1
  - justification
  - what
- id: boost
  source: '0x1e2b4523cb85e35bfbab2230c2d368e3440ff9c1'
  file: MagicFarmStaking.sol
  line: 2695
  has: user.amountEffective = user.amountEffective + received + _boostAmount;
  says: stakeSig adds the signed boost to the stake's effective amount
  for:
  - what
- id: plain
  source: '0x1e2b4523cb85e35bfbab2230c2d368e3440ff9c1'
  file: MagicFarmStaking.sol
  line: 2731
  has: user.amountEffective = user.amountEffective + received;
  says: plain stake() needs no signature and adds no boost
  for:
  - what
- id: unstake
  source: '0x1e2b4523cb85e35bfbab2230c2d368e3440ff9c1'
  file: MagicFarmStaking.sol
  line: 2772
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: unstake returns the stake to the staker without a signature
  for:
  - what
- id: unused-id
  call: '0xa1afeae52f055e11da2ac65a5f41a488c3f053f4'
  fn: txId(bytes32)(bool)
  args:
  - '0x449c406da1fdc0a1039121c096b2fa81a172a75a8e4940880912643013153d54'
  is: false
  says: a fresh transaction id is unused
  for:
  - what
- id: live-try
  call: '0xa1afeae52f055e11da2ac65a5f41a488c3f053f4'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x2994247f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000001270712d7265766965772d61316166656165350000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004127823b6a204222ddf38a44ca32da51c9752cf8eb5394a0731d3c001312ece12e33c68e168294ce3b271e089c86a543ad243fdc66f6ebaaf820b988a710adda791b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xa1afeae52f055e11da2ac65a5f41a488c3f053f4':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000033': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: 'ERC20: insufficient allowance'
  says: with owner() set to the signing key, stakeSig passes every guard and stops only at the token transfer
  for:
  - what
- id: bad-key-try
  call: '0xa1afeae52f055e11da2ac65a5f41a488c3f053f4'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x2994247f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000001270712d7265766965772d61316166656165350000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004127823b6a204222ddf38a44ca32da51c9752cf8eb5394a0731d3c001312ece12e33c68e168294ce3b271e089c86a543ad243fdc66f6ebaaf820b988a710adda791b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: the same signature from a key that is not the owner is refused
  for:
  - evidence-1
  - what
- id: erc1271-try
  call: '0xa1afeae52f055e11da2ac65a5f41a488c3f053f4'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x2994247f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000001270712d7265766965772d61316166656165350000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004127823b6a204222ddf38a44ca32da51c9752cf8eb5394a0731d3c001312ece12e33c68e168294ce3b271e089c86a543ad243fdc66f6ebaaf820b988a710adda791b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xa1afeae52f055e11da2ac65a5f41a488c3f053f4':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000033': '0x0000000000000000000000000000000000000000000000000000000000001271'
    '0x0000000000000000000000000000000000001271':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: Invalid signature
  says: 'an owner with real code that answers ERC-1271 is not asked: the signature is refused'
  for:
  - evidence-1
  - what
- id: owner
  call: '0xa1afeae52f055e11da2ac65a5f41a488c3f053f4'
  fn: owner()(address)
  is: '0xd1f016cd55f44865d287070f82614a87be19dd45'
  says: the owner whose key signs boosts
  for:
  - evidence-2
- id: owner-code
  code: '0xd1f016cd55f44865d287070f82614a87be19dd45'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: rotate-src
  source: '0x1e2b4523cb85e35bfbab2230c2d368e3440ff9c1'
  file: MagicFarmStaking.sol
  line: 622
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership, and with it the signing key, to another account
  for:
  - justification
- id: rotate-try
  call: '0xa1afeae52f055e11da2ac65a5f41a488c3f053f4'
  from: '0xd1f016cd55f44865d287070f82614a87be19dd45'
  data: '0xf2fde38b0000000000000000000000002222222222222222222222222222222222222222'
  is: 0x
  says: the owner's transferOwnership to a new account succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: rotate-other
  call: '0xa1afeae52f055e11da2ac65a5f41a488c3f053f4'
  from: '0x1111111111111111111111111111111111111111'
  data: '0xf2fde38b0000000000000000000000002222222222222222222222222222222222222222'
  reverts_with: 'Ownable: caller is not the owner'
  says: another account cannot transfer ownership
  for:
  - evidence-2
- id: upgrade-src
  source: '0x1e2b4523cb85e35bfbab2230c2d368e3440ff9c1'
  file: MagicFarmStaking.sol
  lines:
  - 2913
  - 2916
  has: onlyOwner
  says: upgrades are authorised by the owner
  for:
  - action
- id: upgrade-try
  call: '0xa1afeae52f055e11da2ac65a5f41a488c3f053f4'
  from: '0xd1f016cd55f44865d287070f82614a87be19dd45'
  data: '0x3659cfe60000000000000000000000001e2b4523cb85e35bfbab2230c2d368e3440ff9c1'
  is: 0x
  says: the owner's upgradeTo succeeds at the block
  for:
  - action
  - evidence-2
- id: end
  call: '0xa1afeae52f055e11da2ac65a5f41a488c3f053f4'
  fn: endBlock()(uint256)
  is: 24119500
  says: rewards are paid up to block 24,119,500
  for:
  - what
- id: restart
  source: '0x1e2b4523cb85e35bfbab2230c2d368e3440ff9c1'
  file: MagicFarmStaking.sol
  lines:
  - 2929
  - 2937
  has: endBlock = _newEndBlock;
  says: the owner can restart rewards with a new end block
  for:
  - what
- id: staked
  call: '0xa1afeae52f055e11da2ac65a5f41a488c3f053f4'
  fn: totalStaked()(uint256)
  is: 2245520780000000000000
  says: 2,245.52 tokens of the pool are users' stakes
  for:
  - notes
- id: held
  call: '0x6a43795941113c2f58eb487001f4f8ee74b6938a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa1afeae52f055e11da2ac65a5f41a488c3f053f4'
  is: 2574178429969016368870
  says: the pool holds 2,574.18 of its staking token, stakes and the reward remainder
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a1afeae5, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: value.usd is 0 (STABUL unpriced), so AGENTS.md leaves whose empty; the 328.66 STABUL reward
    remainder is not shown to be users'' either. The card should show $0 with whose empty. (the card was edited
    after this answer)'
- who: reader-113, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17 notice; stakeSig live (boost; rewards ended, owner can restart); owner can transfer or upgrade;
    refuter''s objection applied: value $0, whose empty'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature (MagicFarmStaking.sol:2903-2906) compares the ECDSA recovery with owner(); live-try shows stakeSig is live at the block, and rotate-try/upgrade-try show the owner can rotate first"
  claims: "4fbe36fb5cf623396ceba1812dd61414f2151788dc85c65346f7cc094be6e41b"
related: []
---

## What happens

The pool adds a stake's reward boost only on the owner's ECDSA signature; no pause or window guards that. Rewards ended at block 24,119,500; the owner can restart them. If the owner's account takes real code, boosts fail; an EIP-7702 delegation still works. Staking and unstaking need no signature.

## Evidence

- [verifySignature](https://etherscan.io/address/0x1e2b4523cb85e35bfbab2230c2d368e3440ff9c1#code) recovers the signature with ECDSA and accepts it only if it comes from owner().
- The [owner](https://etherscan.io/address/0xd1f016cd55f44865d287070f82614a87be19dd45), an account without code, can call transferOwnership or upgrade the pool's code.

## Reviewer notes

### Mechanism

stakeSig (lines 2658-2700) requires a non-zero amount, an unused transaction id, and verifySignature (lines 2894-2907): keccak of (sender, amount, boost, id), EIP-191 prefixed, recovered with ECDSA and compared with owner(). It then adds the boost to the stake's effective amount (line 2695); stake() adds only what was received (line 2731). transferOwnership (line 622) and upgradeTo through _authorizeUpgrade (line 2913) are onlyOwner. restart (line 2929) sets a new end block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: with owner() replaced by a contract that answers the ERC-1271 magic value, stakeSig still reverts with Invalid signature (erc1271-try).
- Ruled out: a closed path: with owner() replaced by a test key, its signature passes every guard and the call reverts only at the token transfer for lack of allowance (live-try); the real owner's slot holds an account without code (owner-code).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
