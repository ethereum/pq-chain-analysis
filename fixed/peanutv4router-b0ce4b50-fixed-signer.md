---
id: peanutv4router-b0ce4b50-fixed-signer
format: 2
title: Peanut link claims stop if the link key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the link key's account takes real code; the claimer can make it vouch and the sender
  can reclaim.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0ce4b507d424d9e019efe7f4d00ff78501e69a4'
  name: PeanutV4Router
  project: squirrel-labs
  code: verified
  code_url: https://etherscan.io/address/0xb0ce4b507d424d9e019efe7f4d00ff78501e69a4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x53a5746ab21b2f33a2a5990133aa64d652f93f39'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell link holders to claim before the link key's account takes real code, or to have that account vouch.
evidence_level: source
checks:
- id: public
  source: '0xb0ce4b507d424d9e019efe7f4d00ff78501e69a4'
  file: src/V4/PeanutRouter.sol
  lines:
  - 60
  - 68
  has: ) public payable {
  says: withdrawAndBridge is public and payable, so the claimer can send it
  for:
  - action
  - justification
  - what
  - whose
- id: recover
  source: '0xb0ce4b507d424d9e019efe7f4d00ff78501e69a4'
  file: src/V4/PeanutRouter.sol
  line: 87
  has: address routingSigner = ECDSA.recover(digest, _routingSignature);
  says: the router recovers the routing signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xb0ce4b507d424d9e019efe7f4d00ff78501e69a4'
  file: src/V4/PeanutRouter.sol
  line: 88
  has: require(routingSigner == deposit.pubKey20, "WRONG ROUTING SIGNER");
  says: the recovered signer must equal the deposit's stored key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0xb0ce4b507d424d9e019efe7f4d00ff78501e69a4'
  file: src/V4/PeanutRouter.sol
  line: 70
  has: PeanutV4.Deposit memory deposit = peanut.getDeposit(_depositIndex);
  says: the router reads the deposit and its key from the Peanut vault
  for:
  - evidence-1
- id: withdraw
  source: '0xb0ce4b507d424d9e019efe7f4d00ff78501e69a4'
  file: src/V4/PeanutRouter.sol
  line: 94
  has: peanut.withdrawDepositAsRecipient(_depositIndex, address(this), _withdrawalSignature);
  says: the router withdraws the deposit with a second signature the vault checks against the same key
  for:
  - evidence-1
  - what
  - whose
- id: send
  source: '0xb0ce4b507d424d9e019efe7f4d00ff78501e69a4'
  file: src/V4/PeanutRouter.sol
  line: 107
  has: 'payable(squidAddress).call{value: ethAmountToSquid}(_squidData)'
  says: the router sends the deposit to Squid on the signed data
  for:
  - what
  - whose
- id: squid
  call: '0xb0ce4b507d424d9e019efe7f4d00ff78501e69a4'
  fn: squidAddress()(address)
  is: '0xce16f69375520ab01377ce7b88f5ba8c48f8d666'
  says: the Squid router address the bridge sends to
  for:
  - what
- id: vaultcheck
  source: '0xe8d82ce1af4f3497836449e0b2e8dd545d2d129a'
  file: src/V4/PeanutV4.2.sol
  lines:
  - 543
  - 544
  has: address depositSigner = getSigner(_recipientAddressHash, _signature); require(depositSigner == _deposit.pubKey20,
    "WRONG SIGNATURE");
  says: the vault checks the withdrawal signature against the deposit's stored key
  for:
  - evidence-1
  - what
- id: getsigner
  source: '0xe8d82ce1af4f3497836449e0b2e8dd545d2d129a'
  file: src/V4/PeanutV4.2.sol
  line: 649
  has: address signer = ECDSA.recover(messageHash, signature);
  says: the vault recovers the withdrawal signer with ECDSA
  for:
  - evidence-1
  - what
- id: setkey
  source: '0xe8d82ce1af4f3497836449e0b2e8dd545d2d129a'
  file: src/V4/PeanutV4.2.sol
  line: 249
  has: 'pubKey20: _pubKey20,'
  says: the deposit stores the key chosen when the deposit is made
  for:
  - evidence-2
  - what
- id: claimedonly
  source: '0xe8d82ce1af4f3497836449e0b2e8dd545d2d129a'
  file: src/V4/PeanutV4.2.sol
  line: 550
  has: deposits[_index].claimed = true;
  says: a withdrawal only marks the deposit claimed and writes no key
  for:
  - evidence-2
  - what
- id: reclaim
  source: '0xe8d82ce1af4f3497836449e0b2e8dd545d2d129a'
  file: src/V4/PeanutV4.2.sol
  lines:
  - 625
  - 626
  has: function withdrawDepositSender(uint256 _index) external nonReentrant returns (bool) { return _withdrawDepositSender(_index,
    msg.sender);
  says: the deposit's sender can reclaim it by a direct call without a signature
  for:
  - evidence-2
  - justification
  - whose
- id: sendercheck
  source: '0xe8d82ce1af4f3497836449e0b2e8dd545d2d129a'
  file: src/V4/PeanutV4.2.sol
  line: 591
  has: require(_deposit.senderAddress == _senderAddress, "NOT THE SENDER");
  says: only the deposit's sender can reclaim it
  for:
  - evidence-2
- id: no1271
  bytecode: '0xb0ce4b507d424d9e019efe7f4d00ff78501e69a4'
  has: 1626ba7e
  absent: true
  says: the router code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: no1271legacy
  bytecode: '0xb0ce4b507d424d9e019efe7f4d00ff78501e69a4'
  has: 20c13b0b
  absent: true
  says: the router code has no legacy ERC-1271 selector
  for:
  - notes
- id: ecdsa-zero
  source: '0xb0ce4b507d424d9e019efe7f4d00ff78501e69a4'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 142
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: the ECDSA library treats a zero recovery as invalid
  for:
  - what
- id: ecdsa-revert
  source: '0xb0ce4b507d424d9e019efe7f4d00ff78501e69a4'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: the ECDSA library reverts when the recovery is invalid
  for:
  - what
- id: claimtx
  tx: '0x36988d1e778140767f0babaa5d68ac64f14072c57e0d2dc39a2eae0a4dc9cbd9'
  to: '0xb0ce4b507d424d9e019efe7f4d00ff78501e69a4'
  ok: true
  says: a claim through this router succeeded
  for:
  - evidence-3
  - what
  - whose
- id: withdrawlog
  logs: '0xe8d82ce1af4f3497836449e0b2e8dd545d2d129a'
  topic: '0x235d68982221ffd040e3bd99e15b4685603afab51b957b8745963fe82cc6d4d6'
  from: 23160933
  to: 23160933
  topics:
  - '0x00000000000000000000000000000000000000000000000000000000000000d8'
  count: 1
  says: the vault emitted WithdrawEvent for deposit 216 in that block
  for:
  - evidence-3
- id: deposit216
  call: '0xe8d82ce1af4f3497836449e0b2e8dd545d2d129a'
  data: '0x9f9fb96800000000000000000000000000000000000000000000000000000000000000d8'
  is: '0x00000000000000000000000082ca09e4a0b7c76afd948da14591a2b2b890184a00000000000000000000000000000000000000000000000000027ca57357c000000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000068a1cf670000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e2ee19d7d67a16e98539603826ac53a88e037005'
  says: deposit 216's key is 0x82ca09e4, its sender 0xe2ee19d7, and it is claimed
  for:
  - evidence-3
  - whose
- id: keycode
  code: '0x82ca09e4a0b7c76afd948da14591a2b2b890184a'
  is: empty
  says: the deposit key's account has no code at the block
  for:
  - evidence-3
- id: keynonce
  nonce: '0x82ca09e4a0b7c76afd948da14591a2b2b890184a'
  is: 0
  says: the deposit key has never sent a transaction
  for:
  - evidence-3
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb0ce4b507d424d9e019efe7f4d00ff78501e69a4'
  is: 0
  says: the router holds no ETH at the block
  for:
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: an account with real code can vouch for its signature; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: team
  source: '0xb0ce4b507d424d9e019efe7f4d00ff78501e69a4'
  file: src/V4/PeanutRouter.sol
  line: 9
  has: // @author Squirrel Labs
  says: the verified source names Squirrel Labs as the author
  for:
  - project
- id: gasless
  source: '0xe8d82ce1af4f3497836449e0b2e8dd545d2d129a'
  file: src/V4/PeanutV4.2.sol
  lines:
  - 131
  - 138
  has: bool valid = SignatureChecker.isValidSignatureNow(signer, digest, signature);
  says: the vault's SignatureChecker path is verifyGaslessReclaim for the sender's reclaim
  for:
  - notes
- id: gaslessfn
  source: '0xe8d82ce1af4f3497836449e0b2e8dd545d2d129a'
  file: src/V4/PeanutV4.2.sol
  lines:
  - 629
  - 635
  has: function withdrawDepositSenderGasless
  says: the ERC-1271 path is the sender's gasless reclaim, not the claim
  for:
  - notes
- id: vault-impl-slot
  storage: '0xe8d82ce1af4f3497836449e0b2e8dd545d2d129a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the vault's EIP-1967 implementation slot is empty
  for:
  - what
- id: vault-beacon-slot
  storage: '0xe8d82ce1af4f3497836449e0b2e8dd545d2d129a'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the vault's EIP-1967 beacon slot is empty
  for:
  - notes
- id: vault-upgrade
  selector: '0xe8d82ce1af4f3497836449e0b2e8dd545d2d129a'
  fn: upgradeTo(address)
  absent: true
  says: the vault has no upgradeTo function
  for:
  - what
- id: router-upgrade
  selector: '0xb0ce4b507d424d9e019efe7f4d00ff78501e69a4'
  fn: upgradeTo(address)
  absent: true
  says: the router has no upgradeTo function
  for:
  - what
- id: claimedonly2
  source: '0xe8d82ce1af4f3497836449e0b2e8dd545d2d129a'
  file: src/V4/PeanutV4.2.sol
  line: 597
  has: deposits[_index].claimed = true;
  says: the sender's reclaim also only marks the deposit claimed
  for:
  - evidence-2
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b0ce4b50, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-198, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PeanutV4Router (verified, not a proxy): withdrawAndBridge pays out a Peanut link deposit when the
    deposit''s pubKey20, set at deposit time and not replaceable, signs; the router stores no key of its own. PQ-17
    fixed-signer, INFORMATIONAL, liveness, covered (no unfixed), whose users: the claimer holds the link key and
    sends the claim itself, so that account can vouch; the deposit''s sender can reclaim via withdrawDepositSender,
    so nothing locks. The vault''s ERC-1271 selector is only for the sender''s gasless reclaim, not the claim path.
    Refuter agreed with no objection; no correction by the reader.'
- who: "reader-198"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card holds: the router and vault need the deposit's fixed pubKey20 signature; the claimer holds that key and can send the public claim and vouch, and the sender can reclaim."
  claims: "cc667801e1c87b9cbf3285443e6d9898ee18901d1e0291a5f5e7edefa20b99e7"
related: []
---

## What happens

PeanutV4Router bridges a Peanut link deposit cross-chain when the deposit's fixed key signs. The key is set at deposit time and cannot be replaced. If its account takes real code the claim fails; an EIP-7702 delegation keeps working. The claimer can send the claim and make that account vouch.

## Evidence

- The [router source](https://etherscan.io/address/0xb0ce4b507d424d9e019efe7f4d00ff78501e69a4#code) recovers the routing signature with ECDSA and requires it to equal the deposit's stored key.
- The [deposit key](https://etherscan.io/address/0xe8d82ce1af4f3497836449e0b2e8dd545d2d129a#code) is stored when the deposit is made and nothing replaces it; the sender can reclaim the deposit.
- A [claim](https://etherscan.io/tx/0x36988d1e778140767f0babaa5d68ac64f14072c57e0d2dc39a2eae0a4dc9cbd9) through this router succeeded with the deposit key 0x82cA…184a, an account without code.

## Reviewer notes

### Mechanism

withdrawAndBridge (PeanutRouter.sol, lines 60-109) is public payable. It reads deposit = PeanutV4(_peanutAddress).getDeposit(_depositIndex) (line 70), builds the EIP-191 version-0 digest (lines 74-86), recovers routingSigner = ECDSA.recover(digest, _routingSignature) (line 87) and requires routingSigner == deposit.pubKey20 (line 88). It calls peanut.withdrawDepositAsRecipient (line 94); the vault recovers that signature with ECDSA (PeanutV4.2.sol line 649) and requires it to equal _deposit.pubKey20 (line 544). The vault stores pubKey20 at deposit creation (line 249 and other paths) and later writes only claimed = true (lines 550, 597); no function replaces it, and the vault is not a proxy. It sends deposit.amount - _peanutFee to Squid (lines 96-107). The sender can reclaim the deposit (lines 625-627), so a failed claim does not lock it. The router has no ERC-1271 selector; a zero recovery reverts (ECDSA.sol lines 139-142, 26-27). Under EIP-8151 an account with real code recovers to nothing, so the claim reverts; an EIP-7702 delegation still recovers. The claimer holds the link key, can send withdrawAndBridge themselves (public payable; the real claim was sent by 0xbbbb…1ec6 with the key 0x82ca…184a's signatures), and can make that account vouch, so the amended text covers it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path on the claim: the router has neither selector; the vault's claim check calls getSigner (PeanutV4.2.sol line 649), which calls ECDSA.recover; SignatureChecker is only in verifyGaslessReclaim (lines 131-138) for the sender's reclaim.
- Ruled out: a setter or upgrade for the deposit's key: the router stores no key and is not a proxy; the vault writes pubKey20 only at deposit creation (lines 249, 318, 361, 404, 450) and later only claimed = true (lines 550, 597); its EIP-1967 slots are empty and it has no upgrade selector.
- Ruled out: a fixed gas amount: ECDSA.recover calls the ecrecover builtin, which forwards all gas (ECDSA.sol line 139).
- Ruled out: locked funds: the sender can reclaim the deposit with withdrawDepositSender (lines 625-627) after the sender check (line 591), without a signature.
- Ruled out: another path for the claimer: the vault's withdraw functions check the same signature against the same pubKey20 (lines 543-544); the sender's reclaim pays the sender.
- Ruled out: a closed path: the router has no pause or state, and the real claim 0x36988d1e…cbd9 succeeded with the deposit key 0x82ca09e4…184a, an account with no code and nonce 0.
- Ruled out: third-party or no-vouch: the claimer holds the link key and can send the public claim, so the signer's account can vouch; the sender can also reclaim.
- Ruled out: an EIP-7702 delegation on the deposit key: EIP-8151 still recovers it.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
