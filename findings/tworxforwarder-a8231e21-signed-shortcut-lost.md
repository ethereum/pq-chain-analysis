---
id: tworxforwarder-a8231e21-signed-shortcut-lost
format: 2
title: Hup forwarder senders with real-code accounts need a burner key or direct call
status: confirmed
severity: INFORMATIONAL
justification: A real-code account loses only requests it signs itself; a burner key or a direct call keeps each
  target usable.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa8231e213a85ba0fbeb42f319175f10e2d849352'
  name: TwoRXForwarder
  code: verified
  code_url: https://etherscan.io/address/0xa8231e213a85ba0fbeb42f319175f10e2d849352#code
  copies: 4
  family: 118872ed0aeff5b89d4b7a660d89c132
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have real-code accounts set an EOA burner key directly on Hup, and on 0x0096c116 if they use it, and update
  0x130bd13f directly.
evidence_level: source
checks:
- id: rec
  source: '0xa8231e213a85ba0fbeb42f319175f10e2d849352'
  file: '@openzeppelin/contracts/metatx/ERC2771Forwarder.sol'
  line: 235
  has: ).tryRecoverCalldata(request.signature);
  says: the request's signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xa8231e213a85ba0fbeb42f319175f10e2d849352'
  file: '@openzeppelin/contracts/metatx/ERC2771Forwarder.sol'
  line: 208
  has: isValid && recovered == request.from
  says: a request is valid only if the recovered signer equals its sender
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0xa8231e213a85ba0fbeb42f319175f10e2d849352'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xa8231e213a85ba0fbeb42f319175f10e2d849352'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the forwarder never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271legacy
  selector: '0xa8231e213a85ba0fbeb42f319175f10e2d849352'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
- id: trust-hup
  call: '0xd1aec7bb7679fa30e74ab30877fbdf96d51333d4'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0xa8231e213a85ba0fbeb42f319175f10e2d849352'
  is: 'true'
  says: Hup trusts this forwarder
  for:
  - evidence-2
  - what
- id: trust-tip
  call: '0x9a8daf359280eb03d734530992691888fa33d476'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0xa8231e213a85ba0fbeb42f319175f10e2d849352'
  is: 'true'
  says: HupTipper trusts this forwarder
  for:
  - what
- id: trust-trade
  call: '0x7eb333ad710d398a38c45d49a6a96568c8276b5f'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0xa8231e213a85ba0fbeb42f319175f10e2d849352'
  is: 'true'
  says: HupTrade trusts this forwarder
  for:
  - what
- id: trust-predict
  call: '0xc77372d05ccc2d30938aa58686671625769f88bd'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0xa8231e213a85ba0fbeb42f319175f10e2d849352'
  is: 'true'
  says: HupPredict trusts this forwarder
  for:
  - what
- id: trust-polls
  call: '0xf01f5519a05b3bd214fc0e038f609c4a9bf008f1'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0xa8231e213a85ba0fbeb42f319175f10e2d849352'
  is: 'true'
  says: HupPolls trusts this forwarder
  for:
  - what
- id: name-hup
  source: '0xd1aec7bb7679fa30e74ab30877fbdf96d51333d4'
  file: v2/Hup.sol
  line: 25
  has: contract Hup is
  says: the contract is Hup
  for:
  - what
- id: name-tip
  source: '0x9a8daf359280eb03d734530992691888fa33d476'
  file: v2/Extensions/HupTipper.sol
  line: 31
  has: contract HupTipper is
  says: the contract is HupTipper
  for:
  - what
- id: name-trade
  source: '0x7eb333ad710d398a38c45d49a6a96568c8276b5f'
  file: v2/Extensions/HupTrade.sol
  line: 35
  has: contract HupTrade is
  says: the contract is HupTrade
  for:
  - what
- id: name-predict
  source: '0xc77372d05ccc2d30938aa58686671625769f88bd'
  file: v2/Extensions/HupPredict.sol
  line: 37
  has: contract HupPredict is
  says: the contract is HupPredict
  for:
  - what
- id: name-polls
  source: '0xf01f5519a05b3bd214fc0e038f609c4a9bf008f1'
  file: v2/Extensions/HupPolls.sol
  line: 49
  has: contract HupPolls is
  says: the contract is HupPolls
  for:
  - what
- id: hup-ctx
  source: '0xd1aec7bb7679fa30e74ab30877fbdf96d51333d4'
  file: v2/Hup.sol
  line: 591
  has: return ERC2771Context._msgSender();
  says: Hup takes its sender from ERC2771Context
  for:
  - evidence-2
  - what
- id: tip-ctx
  source: '0x9a8daf359280eb03d734530992691888fa33d476'
  file: v2/Extensions/HupTipper.sol
  line: 401
  has: return ERC2771Context._msgSender();
  says: HupTipper takes its sender from ERC2771Context
  for:
  - what
- id: trade-ctx
  source: '0x7eb333ad710d398a38c45d49a6a96568c8276b5f'
  file: v2/Extensions/HupTrade.sol
  line: 406
  has: return ERC2771Context._msgSender();
  says: HupTrade takes its sender from ERC2771Context
  for:
  - what
- id: predict-ctx
  source: '0xc77372d05ccc2d30938aa58686671625769f88bd'
  file: v2/Extensions/HupPredict.sol
  line: 833
  has: return ERC2771Context._msgSender();
  says: HupPredict takes its sender from ERC2771Context
  for:
  - what
- id: polls-ctx
  source: '0xf01f5519a05b3bd214fc0e038f609c4a9bf008f1'
  file: v2/Extensions/HupPolls.sol
  line: 584
  has: return ERC2771Context._msgSender();
  says: HupPolls takes its sender from ERC2771Context
  for:
  - what
- id: ctx
  source: '0xd1aec7bb7679fa30e74ab30877fbdf96d51333d4'
  file: '@openzeppelin/contracts/metatx/ERC2771Context.sol'
  lines:
  - 55
  - 65
  has: return super._msgSender();
  says: the appended sender is read only when the trusted forwarder calls; otherwise the caller is the sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ctxsender
  source: '0xd1aec7bb7679fa30e74ab30877fbdf96d51333d4'
  file: '@openzeppelin/contracts/utils/Context.sol'
  line: 18
  has: return msg.sender;
  says: a direct call acts as its caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unpaused-hup
  call: '0xd1aec7bb7679fa30e74ab30877fbdf96d51333d4'
  fn: paused()(bool)
  is: 'false'
  says: Hup is not paused at the block
  for:
  - action
  - justification
  - what
- id: auth-session
  source: '0xd1aec7bb7679fa30e74ab30877fbdf96d51333d4'
  file: v2/Hup.sol
  lines:
  - 80
  - 88
  has: 'userSessions[_msgSender()] = Session({burnerKey: _burnerKey, expiresAt: expiry});'
  says: authorizeSession stores the caller's burner key and expiry
  for:
  - action
  - evidence-3
  - justification
  - what
- id: hup-resolve
  source: '0xd1aec7bb7679fa30e74ab30877fbdf96d51333d4'
  file: v2/Hup.sol
  lines:
  - 493
  - 507
  has: if (session.burnerKey != sender) revert Unauthorized();
  says: Hup acts for the owner when the sender is the owner's unexpired burner key
  for:
  - action
  - evidence-3
  - justification
  - what
- id: tip-resolve
  source: '0x9a8daf359280eb03d734530992691888fa33d476'
  file: v2/Extensions/HupTipper.sol
  lines:
  - 374
  - 388
  has: if (burnerKey != sender) revert Unauthorized();
  says: HupTipper acts for the owner when the sender is the owner's unexpired burner key
  for:
  - action
  - evidence-3
  - what
- id: tip-hup
  call: '0x9a8daf359280eb03d734530992691888fa33d476'
  fn: hupContract()(address)
  is: '0xd1aec7bb7679fa30e74ab30877fbdf96d51333d4'
  says: HupTipper reads sessions from Hup
  for:
  - evidence-3
  - what
- id: trade-resolve
  source: '0x7eb333ad710d398a38c45d49a6a96568c8276b5f'
  file: v2/Extensions/HupTrade.sol
  lines:
  - 379
  - 393
  has: if (burnerKey != sender) revert Unauthorized();
  says: HupTrade acts for the owner when the sender is the owner's unexpired burner key
  for:
  - action
  - evidence-3
  - what
- id: trade-hup
  call: '0x7eb333ad710d398a38c45d49a6a96568c8276b5f'
  fn: hupContract()(address)
  is: '0xd1aec7bb7679fa30e74ab30877fbdf96d51333d4'
  says: HupTrade reads sessions from Hup
  for:
  - evidence-3
  - what
- id: predict-resolve
  source: '0xc77372d05ccc2d30938aa58686671625769f88bd'
  file: v2/Extensions/HupPredict.sol
  lines:
  - 806
  - 820
  has: if (burnerKey != sender) revert Unauthorized();
  says: HupPredict acts for the owner when the sender is the owner's unexpired burner key
  for:
  - action
  - evidence-3
  - what
- id: predict-hup
  call: '0xc77372d05ccc2d30938aa58686671625769f88bd'
  fn: hupContract()(address)
  is: '0xd1aec7bb7679fa30e74ab30877fbdf96d51333d4'
  says: HupPredict reads sessions from Hup
  for:
  - evidence-3
  - what
- id: polls-resolve
  source: '0xf01f5519a05b3bd214fc0e038f609c4a9bf008f1'
  file: v2/Extensions/HupPolls.sol
  lines:
  - 557
  - 571
  has: if (burnerKey != sender) revert Unauthorized();
  says: HupPolls acts for the owner when the sender is the owner's unexpired burner key
  for:
  - action
  - evidence-3
  - what
- id: polls-hup
  call: '0xf01f5519a05b3bd214fc0e038f609c4a9bf008f1'
  fn: hupContract()(address)
  is: '0xd1aec7bb7679fa30e74ab30877fbdf96d51333d4'
  says: HupPolls reads sessions from Hup
  for:
  - evidence-3
  - what
- id: trust-other1
  call: '0x130bd13f5a7aca97cff4ed32ac2ebf94197be88f'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0xa8231e213a85ba0fbeb42f319175f10e2d849352'
  is: 'true'
  says: 0x130bd13f5a7aca97cff4ed32ac2ebf94197be88f also trusts this forwarder
  for:
  - what
- id: trust-other2
  call: '0x0096c116441c1d2e89fe3aa0795ec2d35a884872'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0xa8231e213a85ba0fbeb42f319175f10e2d849352'
  is: 'true'
  says: 0x0096c116441c1d2e89fe3aa0795ec2d35a884872 also trusts this forwarder
  for:
  - what
- id: copy-auth
  selector: '0x0096c116441c1d2e89fe3aa0795ec2d35a884872'
  fn: authorizeSession(address,uint256)
  says: the second Hup copy has its own authorizeSession
  for:
  - action
  - what
- id: copy-sessions
  selector: '0x0096c116441c1d2e89fe3aa0795ec2d35a884872'
  fn: userSessions(address)
  says: the second Hup copy has its own userSessions table
  for:
  - what
- id: copy-nohup
  selector: '0x0096c116441c1d2e89fe3aa0795ec2d35a884872'
  fn: hupContract()
  absent: true
  says: the second Hup copy does not look up sessions in another contract
  for:
  - what
- id: copy-own-slot
  call: '0x0096c116441c1d2e89fe3aa0795ec2d35a884872'
  fn: userSessions(address)(address,uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  override:
    '0x0096c116441c1d2e89fe3aa0795ec2d35a884872':
      stateDiff:
        '0x03bc0908960c0366d32941eb5caa08bf54557a242fb70d605af61dbac6c0c03f': '0x0000000000000000000000002222222222222222222222222222222222222222'
        '0x03bc0908960c0366d32941eb5caa08bf54557a242fb70d605af61dbac6c0c040': '0x00000000000000000000000000000000000000000000000000000000ffffffff'
  is:
  - '0x2222222222222222222222222222222222222222'
  - '4294967295'
  says: the copy reads a session from its own storage
  for:
  - action
  - justification
  - what
- id: copy-burner
  call: '0x0096c116441c1d2e89fe3aa0795ec2d35a884872'
  fn: create(address,uint8,string,uint256,bool)(uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0'
  - x
  - '0'
  - 'true'
  from: '0x2222222222222222222222222222222222222222'
  override:
    '0x0096c116441c1d2e89fe3aa0795ec2d35a884872':
      stateDiff:
        '0x03bc0908960c0366d32941eb5caa08bf54557a242fb70d605af61dbac6c0c03f': '0x0000000000000000000000002222222222222222222222222222222222222222'
        '0x03bc0908960c0366d32941eb5caa08bf54557a242fb70d605af61dbac6c0c040': '0x00000000000000000000000000000000000000000000000000000000ffffffff'
  is: '1'
  says: on the copy, a burner key set in the copy's own storage posts for its owner (simulation)
  for:
  - what
- id: copy-relay
  call: '0x0096c116441c1d2e89fe3aa0795ec2d35a884872'
  data: '0xd85007370000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000178000000000000000000000000000000000000000000000000000000000000002222222222222222222222222222222222222222'
  from: '0xa8231e213a85ba0fbeb42f319175f10e2d849352'
  override:
    '0x0096c116441c1d2e89fe3aa0795ec2d35a884872':
      stateDiff:
        '0x03bc0908960c0366d32941eb5caa08bf54557a242fb70d605af61dbac6c0c03f': '0x0000000000000000000000002222222222222222222222222222222222222222'
        '0x03bc0908960c0366d32941eb5caa08bf54557a242fb70d605af61dbac6c0c040': '0x00000000000000000000000000000000000000000000000000000000ffffffff'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the copy takes the sender this forwarder appends, so a relayed burner request acts for the owner (simulation)
  for:
  - action
  - justification
  - what
- id: copy-direct-auth
  call: '0x0096c116441c1d2e89fe3aa0795ec2d35a884872'
  data: '0x95b571fa000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000003e8'
  from: '0xd1aec7bb7679fa30e74ab30877fbdf96d51333d4'
  is: 0x
  says: an account with real code can set a burner key on the copy by a direct call (simulation)
  for:
  - action
  - justification
  - what
- id: copy-unpaused
  call: '0x0096c116441c1d2e89fe3aa0795ec2d35a884872'
  fn: paused()(bool)
  is: 'false'
  says: the copy is not paused at the block
  for:
  - action
  - what
- id: status-update
  selector: '0x130bd13f5a7aca97cff4ed32ac2ebf94197be88f'
  fn: updateStatus(string,string,string,uint256)
  says: 0x130bd13f has updateStatus
  for:
  - what
- id: status-clear
  selector: '0x130bd13f5a7aca97cff4ed32ac2ebf94197be88f'
  fn: clearStatus()
  says: 0x130bd13f has clearStatus
  for:
  - notes
- id: status-read
  selector: '0x130bd13f5a7aca97cff4ed32ac2ebf94197be88f'
  fn: statuses(address)
  says: 0x130bd13f stores a status per address
  for:
  - what
- id: status-noauth
  selector: '0x130bd13f5a7aca97cff4ed32ac2ebf94197be88f'
  fn: authorizeSession(address,uint256)
  absent: true
  says: 0x130bd13f has no burner-key setter
  for:
  - action
  - justification
  - what
- id: status-nosessions
  selector: '0x130bd13f5a7aca97cff4ed32ac2ebf94197be88f'
  fn: userSessions(address)
  absent: true
  says: 0x130bd13f neither stores nor looks up Hup sessions
  for:
  - action
  - justification
  - what
- id: status-nohup
  selector: '0x130bd13f5a7aca97cff4ed32ac2ebf94197be88f'
  fn: hupContract()
  absent: true
  says: 0x130bd13f has no Hup lookup
  for:
  - action
  - what
- id: status-nohupaddr
  bytecode: '0x130bd13f5a7aca97cff4ed32ac2ebf94197be88f'
  has: d1aec7bb7679fa30e74ab30877fbdf96d51333d4
  absent: true
  says: 0x130bd13f's code does not hold Hup's address
  for:
  - what
- id: status-direct
  call: '0x130bd13f5a7aca97cff4ed32ac2ebf94197be88f'
  data: '0x9446b3a5000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000161000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001620000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016300000000000000000000000000000000000000000000000000000000000000'
  from: '0xd1aec7bb7679fa30e74ab30877fbdf96d51333d4'
  is: 0x
  says: 0x130bd13f accepts a status update sent directly by an account with real code (simulation)
  for:
  - action
  - justification
  - what
- id: status-unpaused
  call: '0x130bd13f5a7aca97cff4ed32ac2ebf94197be88f'
  fn: paused()(bool)
  is: 'false'
  says: 0x130bd13f is not paused at the block
  for:
  - action
  - what
- id: exec-strict
  source: '0xa8231e213a85ba0fbeb42f319175f10e2d849352'
  file: '@openzeppelin/contracts/metatx/ERC2771Forwarder.sol'
  line: 135
  has: if (!_execute(request, true)) {
  says: execute requires a valid request
  for:
  - notes
- id: signer-revert
  source: '0xa8231e213a85ba0fbeb42f319175f10e2d849352'
  file: '@openzeppelin/contracts/metatx/ERC2771Forwarder.sol'
  lines:
  - 272
  - 273
  has: revert ERC2771ForwarderInvalidSigner(signer, request.from);
  says: when a valid request is required, a signer mismatch reverts
  for:
  - notes
- id: batch-atomic
  source: '0xa8231e213a85ba0fbeb42f319175f10e2d849352'
  file: '@openzeppelin/contracts/metatx/ERC2771Forwarder.sol'
  line: 167
  has: bool atomic = refundReceiver == address(0);
  says: executeBatch requires valid requests when refundReceiver is address(0)
  for:
  - notes
- id: batch-call
  source: '0xa8231e213a85ba0fbeb42f319175f10e2d849352'
  file: '@openzeppelin/contracts/metatx/ERC2771Forwarder.sol'
  line: 174
  has: bool success = _execute(requests[i], atomic);
  says: executeBatch passes that choice to _execute for each request
  for:
  - notes
- id: skip-invalid
  source: '0xa8231e213a85ba0fbeb42f319175f10e2d849352'
  file: '@openzeppelin/contracts/metatx/ERC2771Forwarder.sol'
  line: 278
  has: if (isTrustedForwarder && signerMatch && active) {
  says: otherwise a request whose signer does not match is not forwarded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-a8231e21, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TwoRXForwarder 0xa8231e21 relays calls only when the ECDSA-recovered signer equals request.from.
    It has no ERC-1271 path and no admin. It is live at block 26438999, rated INFORMATIONAL, pattern PQ-19. These
    contracts trust it and are unpaused: Hup 0xd1aec7bb, its tip, trade, predict and poll extensions, a Hup copy
    0x0096c116 and a status contract 0x130bd13f. An account that takes real code loses the requests it signs. A
    burner key the account sets directly on Hup still relays on Hup and the four extensions, which read Hup''s sessions.
    0x0096c116 keeps its own sessions, so the key has to be set on it directly; simulations show this works. 0x130bd13f
    has no burner keys and no Hup lookup. A direct updateStatus from an account with real code succeeds in simulation.
    A refuter objected; the author corrected the card, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified ECDSA sender matching and pinned-block trust, unpaused-state and simulation checks support the lost relay shortcut and surviving direct/session paths; no duplicate is filed."
  claims: "de487bdc521791b8407c68b3e7980788ea8b78c84cdb121062d0c3b904916371"
related: []
---

## What happens

This forwarder relays to Hup, its tip, trade, predict and poll contracts, a Hup copy and a status contract for ECDSA signers only. A real-code account loses requests it signs. Its burner key relays on Hup and its extensions, or on the copy if set there; the status contract needs a direct call.

## Evidence

- [The forwarder](https://etherscan.io/address/0xa8231e213a85ba0fbeb42f319175f10e2d849352#code) requires the ECDSA-recovered signer to equal the request's sender; it never asks the sender's account.
- [Hup](https://etherscan.io/address/0xd1aec7bb7679fa30e74ab30877fbdf96d51333d4#code) trusts this forwarder and takes the direct caller as sender when anyone else calls it.
- [Hup](https://etherscan.io/address/0xd1aec7bb7679fa30e74ab30877fbdf96d51333d4#code) and its extensions act for an owner when the owner's unexpired burner key, set by authorizeSession, calls.

## Reviewer notes

### Mechanism

execute and executeBatch call _execute, which calls _validate (ERC2771Forwarder.sol 200-211). The EIP-712 signer is recovered with ECDSA tryRecoverCalldata (line 235; ecrecover at ECDSA.sol line 190). The request is valid only if the recovered address equals request.from (line 208) and the target trusts this forwarder, which then appends request.from to the call. Under EIP-8151 recovery returns zero for a sender with real code, so execute reverts (lines 135, 272-273); executeBatch reverts if refundReceiver is address(0) (lines 167, 174), else skips the request (line 278). Hup (0xd1aec7bb...), HupTipper, HupTrade, HupPredict and HupPolls trust this forwarder and take _msgSender from ERC2771Context. Their _resolveActor (Hup.sol 493-507, HupTipper.sol 374-388, HupTrade.sol 379-393, HupPredict.sol 806-820, HupPolls.sol 557-571) acts for _owner when the sender is the unexpired burner key of Hup's userSessions[_owner]; the extensions read it through hupContract, which is Hup. Hup.authorizeSession (lines 80-88) stores the caller's key; a direct call sets it. 0x0096c116 (unverified) has Hup's selectors and keeps its own userSessions (slot 10 mapping): with a session written to its storage, the burner key posts for the owner directly and through this forwarder (simulations). 0x130bd13f (unverified) has updateStatus/clearStatus/statuses and no session or Hup lookup; a direct updateStatus from a real-code address succeeds (simulation). All three are unpaused.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for senders with code: neither 0x1626ba7e nor 0x20c13b0b is in the forwarder's runtime code, and _validate has no such branch (lines 200-211).
- Ruled out: a fixed gas amount for the recovery: the ECDSA library calls ecrecover with all remaining gas (line 190); request.gas goes only to the target call (line 290).
- Ruled out: a total loss of relayed use on Hup and its extensions: a burner key the account sets directly keeps it (Hup.sol lines 80-88 and 493-507); only requests the account signs itself fail.
- Ruled out: 0x0096c116441c1d2e89fe3aa0795ec2d35a884872 and 0x130bd13f5a7aca97cff4ed32ac2ebf94197be88f also trust this forwarder and have no verified source. 0x0096c116 has authorizeSession and userSessions of its own and no hupContract selector, so a key set on Hup does not count there; the account must call its authorizeSession directly, which a real-code caller can (simulation). 0x130bd13f has no authorizeSession, userSessions or hupContract selector and does not hold Hup's address, so no burner key acts there; a direct updateStatus from a real-code address succeeds (simulation).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
