---
id: nfpstokenairdrop-4b3a1bf5-rotate-signer-before-migrating
format: 2
title: Stored signer must rotate its key before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims need a signature from one stored address, which the owner can replace with setAdminAddress.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f'
  name: NfpsTokenAirdrop
  code: verified
  code_url: https://etherscan.io/address/0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x927eb9a7f02bb68c92551588103c680502d29267'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the stored admin address with setAdminAddress, called by the owner, before the account that holds
  it takes real code.
evidence_level: source
checks:
- id: name
  source: '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f'
  file: NfpTokenAirdrop.sol
  has: contract NfpsTokenAirdrop is Ownable, ReentrancyGuard, WhitelistVerifier {
  says: the contract's declaration line
  line: 16
  for:
  - name
- id: claim-head
  source: '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f'
  file: NfpTokenAirdrop.sol
  has: function claim(
  says: claim is declared here
  line: 106
  for:
  - evidence-1
  - what
- id: claim-mod
  source: '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f'
  file: NfpTokenAirdrop.sol
  has: verifyWhitelist(msg.sender, _bucket, _nonce, signature)
  says: claim's modifier list includes verifyWhitelist with the caller, bucket, nonce and signature
  line: 113
  for:
  - evidence-1
  - justification
  - what
- id: claim-air
  source: '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f'
  file: NfpTokenAirdrop.sol
  has: airdropIsActive
  says: claim's modifier list includes airdropIsActive
  line: 114
  for:
  - what
- id: air-body
  source: '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f'
  file: NfpTokenAirdrop.sol
  has: require(_startTime != 0, "Airdrop has not started"); require(_endTime > block.timestamp, "Airdrop has ended");
  says: airdropIsActive requires a non-zero start time and an end time after the block's timestamp
  lines:
  - 209
  - 213
  for:
  - what
- id: need-tnfp
  source: '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f'
  file: NfpTokenAirdrop.sol
  has: require(uci.tnfpCount > 0, "User must own a tNFP");
  says: after the modifiers claim requires the caller's tNFP count above zero, with this revert text
  line: 118
  for:
  - notes
- id: vw-head
  source: '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f'
  file: WhitelistVerifier.sol
  has: modifier verifyWhitelist(
  says: verifyWhitelist is declared here
  line: 11
  for:
  - evidence-1
  - what
- id: vw-body
  source: '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f'
  file: WhitelistVerifier.sol
  has: bytes32 messageHash = getMessageHash(_to, _bucket, _nonce); bytes32 ethSignedMessageHash = getEthSignedMessageHash(messageHash);
    require( adminAddress == recoverSigner(ethSignedMessageHash, signature), "Message was not signed by admin" );
    _;
  says: the whole modifier hashes the arguments and requires adminAddress to equal recoverSigner of the signature
  lines:
  - 11
  - 24
  for:
  - what
- id: vw-cmp
  source: '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f'
  file: WhitelistVerifier.sol
  has: adminAddress == recoverSigner(ethSignedMessageHash, signature),
  says: the modifier compares the stored admin address with recoverSigner's result
  line: 20
  for:
  - evidence-1
  - justification
  - what
- id: vw-msg
  source: '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f'
  file: WhitelistVerifier.sol
  has: '"Message was not signed by admin"'
  says: the failing comparison reverts with this text
  line: 21
  for:
  - notes
- id: rs-head
  source: '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f'
  file: WhitelistVerifier.sol
  has: function recoverSigner(
  says: recoverSigner is declared here
  line: 48
  for:
  - evidence-1
  - what
- id: rs-body
  source: '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f'
  file: WhitelistVerifier.sol
  has: (bytes32 r, bytes32 s, uint8 v) = splitSignature(_signature); return ecrecover(_ethSignedMessageHash, v,
    r, s);
  says: the whole function splits the signature and returns the ecrecover result
  lines:
  - 48
  - 54
  for:
  - what
- id: rs-ec
  source: '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f'
  file: WhitelistVerifier.sol
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: recoverSigner returns ecrecover's result
  line: 53
  for:
  - evidence-1
  - justification
  - what
- id: set-head
  source: '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f'
  file: NfpTokenAirdrop.sol
  has: function setAdminAddress(address _adminAddress) public onlyOwner {
  says: setAdminAddress is declared with the onlyOwner modifier
  line: 60
  for:
  - action
  - evidence-2
  - justification
- id: set-body
  source: '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f'
  file: NfpTokenAirdrop.sol
  has: _setAdminAddress(_adminAddress);
  says: setAdminAddress calls _setAdminAddress
  lines:
  - 60
  - 62
  for:
  - action
  - evidence-2
  - justification
- id: set-write
  source: '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f'
  file: WhitelistVerifier.sol
  has: adminAddress = _adminAddress;
  says: _setAdminAddress assigns the stored admin address
  lines:
  - 7
  - 9
  for:
  - action
  - evidence-2
  - justification
- id: only-owner
  source: '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  has: 'modifier onlyOwner() { require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be owner()
  lines:
  - 42
  - 45
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: owner
  call: '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f'
  fn: owner()(address)
  is: '0x927eb9a7f02bb68c92551588103c680502d29267'
  says: owner() reads this address
  for:
  - action
  - justification
  - what
- id: slot2
  storage: '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000002'
  is: '0x000000000000000000000000927eb9a7f02bb68c92551588103c680502d29267'
  says: storage slot 2 reads the same address
  for:
  - what
- id: owner-code
  code: '0x927eb9a7f02bb68c92551588103c680502d29267'
  is: empty
  says: that account holds no code at the block
  for:
  - what
- id: owner-nonce
  nonce: '0x927eb9a7f02bb68c92551588103c680502d29267'
  is: 22
  says: that account has sent 22 transactions
  for:
  - what
- id: diff-plain
  call: '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f'
  data: '0x5eddd1570000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041b847411b02d997d131fa638ff8af1a1ee9287788cb7629f9052ba8c299a38922517d3016749603c811eb33e6b3d03addca45ee0fae2916a13bcc34dcd4a0887b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Message was not signed by admin
  says: a throwaway key's signature for (caller, bucket 1, nonce 0) is refused by the signer comparison
  for:
  - what
- id: diff-set
  call: '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f'
  data: '0x5eddd1570000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041b847411b02d997d131fa638ff8af1a1ee9287788cb7629f9052ba8c299a38922517d3016749603c811eb33e6b3d03addca45ee0fae2916a13bcc34dcd4a0887b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000004ec44586827e826b8ea98f9a47f65cf7a5275e58'
  reverts_with: User must own a tNFP
  says: with slot 2 set to that key's address the same call passes the signer comparison and the time guard and
    stops at the tNFP requirement
  for:
  - what
- id: diff-changed
  call: '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f'
  data: '0x5eddd1570000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041b847411b02d997d131fa638ff8af1a1ee9287788cb7629f9052ba8c299a38922517d3016749603c811eb33e6b3d03addca45ee0fae2916a13bcc34dcd4a0887b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000004ec44586827e826b8ea98f9a47f65cf7a5275e58'
  reverts_with: Message was not signed by admin
  says: with slot 2 still set to that key, the same signature over a changed bucket is refused by the signer comparison
  for:
  - what
- id: set-bad
  call: '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f'
  data: '0x2c1e816d0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: setAdminAddress from a non-owner reverts with the onlyOwner text
  for:
  - action
  - evidence-2
  - justification
- id: set-ok
  call: '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f'
  data: '0x2c1e816d0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x927eb9a7f02bb68c92551588103c680502d29267'
  reverts: false
  says: the same call from the owner does not revert
  for:
  - action
  - evidence-2
  - justification
- id: window
  call: '0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f'
  fn: userClaimInfo(address,uint256)((bool,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256))
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  is:
  - true
  - 0
  - 153301886792452830188679
  - 76650943396226415094339
  - 0
  - 0
  - 0
  - 1649157196
  - 1960197196
  says: userClaimInfo returns, for its last two fields, start time 1649157196 and end time 1960197196
  for:
  - what
- id: block-time
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's timestamp reads 1794969479
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x4b3a1bf5, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Claims need a signature from one stored address, which the owner can replace
    with setAdminAddress. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyWhitelist compares adminAddress with ecrecover (WhitelistVerifier.sol:20,53); slot2 = owner() with no code; setAdminAddress is onlyOwner; diff-set shows the time guard passes at the block."
  claims: "3488b47a6fd70c0861104407f529d3123c6ff15eb22482a2ea313b60d85a0987"
related: []
---

## What happens

claim runs verifyWhitelist, which requires the ecrecover result to equal the stored admin address. That address is the owner's: an account with no code that has sent 22 transactions. Start time reads 1649157196, end time 1960197196 and the block time 1794969479.

## Evidence

- [claim](https://etherscan.io/address/0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f#code) runs verifyWhitelist, which compares the ecrecover result with the stored admin address.
- [setAdminAddress](https://etherscan.io/address/0x4b3a1bf5780fc3450f5007307a8f055b9ac9148f#code) replaces the stored admin address and is onlyOwner.

## Reviewer notes

### Mechanism

claim (claim-head) carries the verifyWhitelist modifier (claim-mod) and then airdropIsActive (claim-air). The modifier compares adminAddress with recoverSigner's result (vw-body, vw-cmp); recoverSigner returns ecrecover's result (rs-body, rs-ec). The differential diff-plain, diff-set, diff-changed shows that slot 2 is the compared address: a throwaway key's signature passes the comparison with slot 2 set to that key's address, is refused without it and is refused with a changed bucket; the next requirement is need-tnfp. The slot 2 read (slot2) equals owner() (owner). setAdminAddress (set-head, set-body, set-write) assigns it and is onlyOwner (only-owner, set-bad, set-ok).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the final ERC-1271 selector is absent from the runtime code (no-1271) and the signer check is the ecrecover comparison read whole (vw-body, rs-body).
- Ruled out: Guards after the signature check that depend on the caller or on private counters (tNFP count, claim history, token balance) are not read; see Questions.

### Questions

- Whether any account can pass the guards after the signature check, which depend on the caller (its tNFP count, its claim history) and on private claim counters, is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
