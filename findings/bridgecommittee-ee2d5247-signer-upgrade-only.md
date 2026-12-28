---
id: bridgecommittee-ee2d5247-signer-upgrade-only
format: 2
title: 'Sui bridge money locks if enough committee members take real code'
status: confirmed
severity: HIGH
justification: 'Users can''t make a member vouch; if enough move, the bridge''s money locks unless the members sign an upgrade first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  name: BridgeCommittee
  code: verified
  code_url: https://etherscan.io/address/0xa470ca92126bd6b6f6e98f3010c7e384f223b63b#code
  proxy_of: '0xa470ca92126bd6b6f6e98f3010c7e384f223b63b'
  copies: 5
  family: aa89732c3434a2c3e02df31c039228cd
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 2869
impact: funds-locked
unfixed: third-party
action: Replace a member's key through an upgrade the committee signs before that member moves its account to real
  code.
evidence_level: source
checks:
- id: sui-src
  source: '0xa470ca92126bd6b6f6e98f3010c7e384f223b63b'
  file: contracts/BridgeCommittee.sol
  line: 9
  has: This contract manages the committee members of the SuiBridge
  says: the verified source says it holds the committee of the Sui bridge
  for:
  - what
- id: bridge-committee
  call: '0xda3bd1fe1973470312db04551b65f401bc8a92fd'
  fn: committee()(address)
  is: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  says: the live Sui bridge asks this committee
  for:
  - evidence-3
  - what
  - whose
- id: impl
  storage: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xa470ca92126bd6b6f6e98f3010c7e384f223b63b'
  says: the committee runs the verified BridgeCommittee code
  for:
  - evidence-2
- id: ecdsa
  source: '0xa470ca92126bd6b6f6e98f3010c7e384f223b63b'
  file: contracts/BridgeCommittee.sol
  line: 92
  has: (signer,,) = ECDSA.tryRecover(BridgeUtils.computeHash(message), v, r, s);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-stake
  source: '0xa470ca92126bd6b6f6e98f3010c7e384f223b63b'
  file: contracts/BridgeCommittee.sol
  line: 95
  has: 'require(committeeStake[signer] > 0, "BridgeCommittee: Signer has no stake");'
  says: a recovered address without stake makes the whole check revert
  for:
  - justification
  - what
- id: stake-sum
  source: '0xa470ca92126bd6b6f6e98f3010c7e384f223b63b'
  file: contracts/BridgeCommittee.sol
  lines:
  - 102
  - 105
  has: 'require(approvalStake >= requiredStake, "BridgeCommittee: Insufficient stake amount");'
  says: the signers' stake is summed and must reach the threshold
  for:
  - evidence-1
  - what
- id: transfer-threshold
  source: '0xa470ca92126bd6b6f6e98f3010c7e384f223b63b'
  file: contracts/utils/BridgeUtils.sol
  line: 56
  has: uint32 public constant TRANSFER_STAKE_REQUIRED = 3334;
  says: a transfer needs 3,334 stake units
  for:
  - what
- id: set-once
  source: '0xa470ca92126bd6b6f6e98f3010c7e384f223b63b'
  file: contracts/BridgeCommittee.sol
  lines:
  - 30
  - 51
  has: committeeStake[committee[i]] = stake[i];
  says: members and their stake are written in initialize, the only place that writes them
  for:
  - action
  - evidence-1
  - what
- id: initialized
  storage: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: initialize has run and cannot run again
  for:
  - action
  - what
- id: upgrade-path
  source: '0xa470ca92126bd6b6f6e98f3010c7e384f223b63b'
  file: contracts/utils/CommitteeUpgradeable.sol
  lines:
  - 45
  - 58
  has: _upgradeAuthorized = true;
  says: upgradeWithSignatures verifies an UPGRADE message signed by the committee and authorizes the upgrade
  for:
  - action
  - evidence-2
  - justification
  - what
- id: authorize
  source: '0xa470ca92126bd6b6f6e98f3010c7e384f223b63b'
  file: contracts/utils/CommitteeUpgradeable.sol
  line: 71
  has: 'require(_upgradeAuthorized, "CommitteeUpgradeable: Unauthorized upgrade");'
  says: no upgrade goes through without that signed authorization
  for:
  - action
  - evidence-2
  - what
- id: upgrade-threshold
  source: '0xa470ca92126bd6b6f6e98f3010c7e384f223b63b'
  file: contracts/utils/BridgeUtils.sol
  line: 59
  has: uint32 public constant UPGRADE_STAKE_REQUIRED = 5001;
  says: an upgrade needs signatures worth 5,001 stake units
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade-nonce
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: nonces(uint8)(uint64)
  args:
  - 5
  is: 0
  says: no signed upgrade of the committee has run
  for:
  - notes
- id: config-set
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: config()(address)
  is: '0x72d34fe82c71bf8120647518e5128e53106a1540'
  says: the config is set, so initializeConfig is closed
  for:
  - notes
- id: ecrecover-gas
  source: '0xa470ca92126bd6b6f6e98f3010c7e384f223b63b'
  file: dependencies/@openzeppelin-contracts-5.0.1/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses Solidity's ecrecover, which forwards all gas
  for:
  - notes
- id: tx-transfer
  tx: '0x042a71b7e6aba6fb743c2654f3915935de99c466559c4664156b0f789966b48e'
  to: '0xda3bd1fe1973470312db04551b65f401bc8a92fd'
  ok: true
  says: a signed transfer sent to the bridge succeeded
  for:
  - evidence-3
- id: vault
  call: '0xda3bd1fe1973470312db04551b65f401bc8a92fd'
  fn: vault()(address)
  is: '0x312e67b47a2a29ae200184949093d92369f80b53'
  says: the vault the bridge pays from
  for:
  - whose
- id: vault-owner
  call: '0x312e67b47a2a29ae200184949093d92369f80b53'
  fn: owner()(address)
  is: '0xda3bd1fe1973470312db04551b65f401bc8a92fd'
  says: the bridge owns the vault
  for:
  - whose
- id: vault-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x312e67b47a2a29ae200184949093d92369f80b53'
  is: 3243900805124886267184
  says: the bridge's vault holds users' bridged WETH
  for:
  - whose
- id: s01
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0xd76b5e12dc125250cd1f4dbdc581ed3a75541af5'
  is: 145
  says: a signer of the transfer holds 145 stake units
  for:
  - notes
- id: s02
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x9b7ba78c021f9e616636074b435a39724de82f64'
  is: 286
  says: a signer of the transfer holds 286 stake units
  for:
  - notes
- id: s03
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0xf90ee80cf156e7bdf0ee4a1a135658b67aacb5cd'
  is: 312
  says: a signer of the transfer holds 312 stake units
  for:
  - notes
- id: s04
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x484599913ad96dbbe5a827f0e52c2cc0c04e08e5'
  is: 153
  says: a signer of the transfer holds 153 stake units
  for:
  - notes
- id: s05
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x66eeb8a57092f8de077fae720c6495c087bd3f9f'
  is: 271
  says: a signer of the transfer holds 271 stake units
  for:
  - notes
- id: s06
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x1150a4ca6e4dc92196ecadfb0a9e3823d5e92ccb'
  is: 149
  says: a signer of the transfer holds 149 stake units
  for:
  - notes
- id: s07
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x36398267315f8aba5c6c3bcbc26c3447d202421c'
  is: 146
  says: a signer of the transfer holds 146 stake units
  for:
  - notes
- id: s08
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x10ed9f56cea76d9768c3e03e194d1114cda3fcfb'
  is: 177
  says: a signer of the transfer holds 177 stake units
  for:
  - notes
- id: s09
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0xcfbf09860d22c29296574f7bc55433d12ffb65d2'
  is: 177
  says: a signer of the transfer holds 177 stake units
  for:
  - notes
- id: s10
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0xd6bfaf1afd47a0b17956fc0bf445be9fbebc7af9'
  is: 310
  says: a signer of the transfer holds 310 stake units
  for:
  - notes
- id: s11
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x1dd8322069eb61914a2304de98da42bbed352db5'
  is: 190
  says: a signer of the transfer holds 190 stake units
  for:
  - notes
- id: s12
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x0b592dda24dc5030e5ea1146d3adbc1ba0847bb9'
  is: 180
  says: a signer of the transfer holds 180 stake units
  for:
  - notes
- id: s13
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0xa15d5a0be2c8e59172d075dfbbbf3619626be52c'
  is: 151
  says: a signer of the transfer holds 151 stake units
  for:
  - notes
- id: s14
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x3041420817f82c78e6fc11898ee99a6eef28afe7'
  is: 242
  says: a signer of the transfer holds 242 stake units
  for:
  - notes
- id: s15
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0xad5ff4050fe8b12b38833d359778429c4d47a940'
  is: 158
  says: a signer of the transfer holds 158 stake units
  for:
  - notes
- id: s16
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0xbe2d217742c617243300888731c910352b6a1aa0'
  is: 241
  says: a signer of the transfer holds 241 stake units
  for:
  - notes
- id: s17
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x32178890ede16ad9628bdac80d5ad9e1b55ecc89'
  is: 182
  says: a signer of the transfer holds 182 stake units
  for:
  - notes
- id: c01
  code: '0xd76b5e12dc125250cd1f4dbdc581ed3a75541af5'
  is: empty
  says: this signer's account has no code
  for:
  - notes
- id: c02
  code: '0x9b7ba78c021f9e616636074b435a39724de82f64'
  is: empty
  says: this signer's account has no code
  for:
  - notes
- id: c03
  code: '0xf90ee80cf156e7bdf0ee4a1a135658b67aacb5cd'
  is: empty
  says: this signer's account has no code
  for:
  - notes
- id: c04
  code: '0x484599913ad96dbbe5a827f0e52c2cc0c04e08e5'
  is: empty
  says: this signer's account has no code
  for:
  - notes
- id: c05
  code: '0x66eeb8a57092f8de077fae720c6495c087bd3f9f'
  is: empty
  says: this signer's account has no code
  for:
  - notes
- id: c06
  code: '0x1150a4ca6e4dc92196ecadfb0a9e3823d5e92ccb'
  is: empty
  says: this signer's account has no code
  for:
  - notes
- id: c07
  code: '0x36398267315f8aba5c6c3bcbc26c3447d202421c'
  is: empty
  says: this signer's account has no code
  for:
  - notes
- id: c08
  code: '0x10ed9f56cea76d9768c3e03e194d1114cda3fcfb'
  is: empty
  says: this signer's account has no code
  for:
  - notes
- id: c09
  code: '0xcfbf09860d22c29296574f7bc55433d12ffb65d2'
  is: empty
  says: this signer's account has no code
  for:
  - notes
- id: c10
  code: '0xd6bfaf1afd47a0b17956fc0bf445be9fbebc7af9'
  is: empty
  says: this signer's account has no code
  for:
  - notes
- id: c11
  code: '0x1dd8322069eb61914a2304de98da42bbed352db5'
  is: empty
  says: this signer's account has no code
  for:
  - notes
- id: c12
  code: '0x0b592dda24dc5030e5ea1146d3adbc1ba0847bb9'
  is: empty
  says: this signer's account has no code
  for:
  - notes
- id: c13
  code: '0xa15d5a0be2c8e59172d075dfbbbf3619626be52c'
  is: empty
  says: this signer's account has no code
  for:
  - notes
- id: c14
  code: '0x3041420817f82c78e6fc11898ee99a6eef28afe7'
  is: empty
  says: this signer's account has no code
  for:
  - notes
- id: c15
  code: '0xad5ff4050fe8b12b38833d359778429c4d47a940'
  is: empty
  says: this signer's account has no code
  for:
  - notes
- id: c16
  code: '0xbe2d217742c617243300888731c910352b6a1aa0'
  is: empty
  says: this signer's account has no code
  for:
  - notes
- id: c17
  code: '0x32178890ede16ad9628bdac80d5ad9e1b55ecc89'
  is: empty
  says: this signer's account has no code
  for:
  - notes
- id: tryrecover-zero
  source: '0xa470ca92126bd6b6f6e98f3010c7e384f223b63b'
  file: dependencies/@openzeppelin-contracts-5.0.1/utils/cryptography/ECDSA.sol
  lines:
  - 142
  - 145
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: an empty ecrecover result is returned as address(0), not skipped
  for:
  - what
- id: zero-no-stake
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: committeeStake(address)(uint16)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: address 0 has no stake, so the stake check reverts
  for:
  - what
- id: zero-not-blocklisted
  call: '0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f'
  fn: blocklist(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: address 0 passes the blocklist test and reaches the no-stake revert
  for:
  - what
- id: "vault-usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x312e67b47a2a29ae200184949093d92369f80b53"]
  is: 6255332620926
  says: "the bridge's vault holds 6,255,332 USDT"
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ee2d5247, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: a member with real code does not just stop counting; its signature recovers to address
    0, which has no stake, so verifySignatures reverts the whole transfer unless that signature is left out. Say:
    ''A member whose account takes real code makes the whole check fail unless its signature is left out, and the
    rest must still reach 3,334; an EIP-7702 delegation still counts.'' (the card was edited after this answer)'
- who: reader-16, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The live Sui bridge''s committee (the bridge''s committee() at the block): each member''s ECDSA
    signature adds its stake and a transfer needs 3,334; members are set once and only an upgrade signed by 5,001
    stake replaces them. Re-rated from LOW to INFORMATIONAL PQ-17 on the same root issue: users deposit on Sui before
    members sign, so a migrating member delays rather than locks. Reader correction on the refuter''s one objection:
    a member whose account has real code does not just stop counting; its signature recovers to address zero, which
    has no stake, so the whole check reverts unless that signature is left out; the sentence now says so with the
    refuter''s source and call checks. The same correction was made on the dormant committee 0xc3ea4591, which runs
    the same code. The bridge''s own gas-limit issue belongs on the bridge''s row.'
- who: "reader-16"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: members set only in initialize (BridgeCommittee.sol:51), tryRecover+stake check at :92-95, upgrade only via 5,001-stake signed message (CommitteeUpgradeable.sol:58,71); node checks ok"
  claims: "76a2b466711cb7de015c6b0ff0e20c8274733ea26578bc682a28e565bced806b"
- who: "skylenet:T-01a2bcc5-a7da-72ae-b313-1e44bd3df342, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BridgeCommittee.sol recovers ECDSA signers and requires stake thresholds (3,334 transfer, 5,001 upgrade); committeeStake is initialize-only, and the vault holds 6.26M USDT and 3,244 WETH."
  claims: "bbe265e919edea26426b0a4f116ab5ded6f184fe64373179db6f603a22822756"
related: []
---

## What happens

The Sui bridge pays out of its vault, 6.26 million USDT and 3,244 WETH among other tokens, only on ECDSA signatures of committee members with enough stake. If enough members take real code, nothing pays out, nor can an upgrade pass. Users can't make a member vouch; a 7702 delegation still works.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xa470ca92126bd6b6f6e98f3010c7e384f223b63b#code) recovers each signature with ECDSA and adds the stake that initialize gave the recovered member.
- [upgradeWithSignatures](https://etherscan.io/address/0xa470ca92126bd6b6f6e98f3010c7e384f223b63b#code) is the only way to change the code and needs member signatures worth 5,001 stake units.
- The live bridge asks this committee, and [a signed transfer](https://etherscan.io/tx/0x042a71b7e6aba6fb743c2654f3915935de99c466559c4664156b0f789966b48e) went through the bridge at block 26,375,407.

## Reviewer notes

### Mechanism

The Sui bridge (0xda3b…92fd) calls committee() and gets this proxy to BridgeCommittee. verifySignatures recovers each signature with ECDSA.tryRecover, requires the recovered address not blocklisted and with stake, refuses duplicates by index bitmap, and sums the stake against the message type's threshold (3,334 for a transfer, 5,001 for an upgrade). Under EIP-8151 a member with real code does not recover, so including its signature reverts the check; the relayer must leave it out and find other stake. committeeStake is written only in initialize, which has run, so no function adds or replaces a member; updateBlocklistWithSignatures only disables members. upgradeWithSignatures (5,001 stake) sets the one-shot flag _authorizeUpgrade requires; the UPGRADE nonce is 0, so no upgrade has run. The 17 signers recovered offline from transfer 0x042a…b48e hold 3,470 stake units, none blocklisted, all with empty code. The bridge-owned vault 0x312e…0b53 holds 3,243.9 WETH. Relayers bring the members' signatures, and users of the bridge lose when too few count. A transfer needs 3,334 stake units and an upgrade 5,001. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Like bridgeimplementation-3ee18b22, rated HIGH: users' funds would lock for good, and only an upgrade the members sign first prevents it.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: ERC-1271 or a code-size path for members with code: none; verifySignatures recovers with ECDSA only (lines 87-105).
- Ruled out: Not in use: this is the committee the live bridge calls, initialized, with 2,771 recoveries in the two-week window up to block 26,435,793.
- Ruled out: A function that replaces members: none; initialize has run, the blocklist only disables, initializeConfig is closed (config set).
- Ruled out: Fixed gas: Solidity ecrecover in OpenZeppelin ECDSA forwards all gas; the scanner found no gas constant.
- Ruled out: Replay 0x08fd…4fa5 reverts under EIP-8151 alone, but it is sent to the bridge (limit 537,610, used 521,310 today, 529,860 under the change): a sender gas-limit issue for the bridge's card. Not cited.
- Ruled out: Signature checked after someone acted on it: a user deposits on Sui before members sign, and a member can already withhold its signature, so migrating adds nothing; a notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to HIGH: someone other than the signer loses and can't make it vouch (#6011).
