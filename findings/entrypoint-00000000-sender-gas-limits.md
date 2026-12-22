---
id: entrypoint-00000000-sender-gas-limits
format: 2
title: A bundle sent to this entry point runs out of gas under EIP-8151
status: candidate
severity: LOW
justification: 686 gas of spare at its inner-call gas check, under the 2,900 a cold recovery adds; the sender can
  raise the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  name: EntryPoint
  code: verified
  code_url: https://etherscan.io/address/0x0000000071727de22e5e9d8baf0edac6f37da032#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 110972
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Have the bundler that sent this bundle, 0xfA0e...6072, and other bundlers re-estimate handleOps gas limits
  under EIP-8151.
evidence_level: executed
checks:
- id: tx
  tx: '0xd28c2eeec57c334227d47fe8e2371628b54eeba4ac4d1dbb81ea6fa0fc02a032'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: 'handleOps from 0xfA0e...6072: limit 996,442, least that passes 995,756 at the block before, 995,755 reverts
    AA95'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: aa95
  source: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  file: contracts/core/EntryPoint.sol
  line: 126
  has: revert FailedOp(opIndex, "AA95 out of gas");
  says: too little gas for the inner call reverts the whole bundle with AA95
  for:
  - evidence-2
  - what
- id: check-gas
  source: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  file: contracts/core/EntryPoint.sol
  lines:
  - 327
  - 330
  has: gasleft() * 63 / 64 < callGasLimit + mUserOp.paymasterPostOpGasLimit + INNER_GAS_OVERHEAD
  says: 63/64 of the gas left must cover the signed call limit, the paymaster post-op limit and 10,000
  for:
  - evidence-2
  - what
- id: overhead
  source: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  file: contracts/core/EntryPoint.sol
  line: 39
  has: uint256 private constant INNER_GAS_OVERHEAD = 10000;
  says: the constant added to the signed limits in that check is 10,000 gas
  for:
  - evidence-2
  - what
- id: forwards
  source: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  file: contracts/core/EntryPoint.sol
  line: 109
  has: success := call(gas(), address(), 0, add(innerCall, 0x20), mload(innerCall), 0, 32)
  says: the inner call gets all the gas left, so only the sender's limit decides
  for:
  - action
  - what
- id: nexus
  source: '0x54f220e4f0deab58be26153df5a674668b9d7fb2'
  file: contracts/nexus/Nexus.sol
  lines:
  - 138
  - 140
  has: validator = _handleValidator(op.nonce.getValidator());
  says: the account validates the operation through a validator module it looks up
  for:
  - notes
- id: sender-log
  logs: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - '0x90c4853b03488c2b1aeda8e254c4afce2b32bb309e3d3a2c86acb4842eaf7cac'
  - '0x00000000000000000000000086f8c5821f6c61b2296bba9cd2526415a385bc13'
  from: 26343435
  to: 26343435
  count: 1
  says: the event of this bundle's operation, from the account that validates with that recovery
  for:
  - what
- id: validator
  call: '0x86f8c5821f6c61b2296bba9cd2526415a385bc13'
  fn: getDefaultValidator()(address)
  is: '0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4'
  says: the account's default validator is the K1MeeValidator module
  for:
  - what
- id: k1-owner
  source: '0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4'
  file: contracts/validators/stx-validator/K1MeeValidator.sol
  line: 169
  has: address owner = getOwner(userOp.sender);
  says: the validator recovers the account's owner key from the signature
  for:
  - evidence-3
  - what
- id: ecdsa
  source: '0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4'
  file: contracts/lib/util/EcdsaHelperLib.sol
  line: 34
  has: if (hash.tryRecover(signature) == expectedSigner) return true;
  says: the validation is one ecrecover of the hash, compared with the owner
  for:
  - evidence-3
  - what
- id: owner
  call: '0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4'
  fn: getOwner(address)(address)
  args:
  - '0x86f8c5821f6c61b2296bba9cd2526415a385bc13'
  is: '0x6bde484220396d170b814f0348fa04e38771c650'
  says: the key the account's validation recovers
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x6bde484220396d170b814f0348fa04e38771c650'
  is: empty
  at: 26343435
  says: the recovered key's account has no code, so the recovery still returns it
  for:
  - evidence-3
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a cold recovery costs 3,100 more under EIP-8151, a warm one 200
  for:
  - justification
  - what
- id: no-upgrade
  storage: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the entry point's implementation slot is empty, so it is not a proxy
  for:
  - upgradeable
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-71727de2, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: 'agree: title (note, not blocking): it carries the gas amount 686, and AGENTS.md asks titles to carry no
    amounts; the statement itself is true.; justification (note): the 686 is the gas-limit headroom above the least
    limit that passes; the check''s own 63/64-scaled spare at 996,442 is 675, so ''spare at its inner-call gas check''
    reads about 11 gas high (Evidence-1 states it exactly).; facts.upgradeable (note): the EIP-1967 check alone
    does not answer the tool''s DELEGATECALL note; citing delegateAndRevert'''
- who: reader-63, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: author a-71727de2 + refuter r-71727de2 agree; tx 0xd28c2eee goes to this EntryPoint, 686 gas headroom
    vs 3,100 cold recovery; AA95 is the failing check; candidate on the open more-gas question'
- who: "reader-63"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: the bundle 0xd28c2eee is sent to this EntryPoint, its 996,442 limit leaves 686 above the 995,756 the AA95 inner-call check needs, and the account's one cold recovery of a codeless owner key makes EIP-8151 add 3,100, which only the sender's limit can cover. The card is a candidate on the one open more-gas question."
  claims: "c4e6c07e560679e2b3e15735ecb309e1bf5ce444b8846dd96d8de3684436b282"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the one recovery runs cold inside the checked limits; the amended text still charges a cold recovery 5,900, and nobody can warm the signer in the bundler's validation"
  claims: "fff1f375d9cc55d2625b54ee8f3f625cdcf17dc26375c733529520df5f49bb45"
- who: "skylenet:T-01a29b68-1c7a-7552-a560-73446af9be3d, Amazon Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 686 spare against a 2,900 cold-recovery surcharge; the account loses and only the bundler can warm its owner key, so third-party holds."
  claims: "94094db42b76f1b6ce191f70dbf70e1ae224ccdf0250c8bc989733ac7c49a75c"
related: []
---

## What happens

The account loses this bundle's operation: it validates by a cold recovery of its owner key, and the amended text still charges a cold recovery 5,900 at the 63/64 check that had 686 to spare. Only the bundler sending the transaction can warm that key with an access list.

## Evidence

- [The bundle](https://etherscan.io/tx/0xd28c2eeec57c334227d47fe8e2371628b54eeba4ac4d1dbb81ea6fa0fc02a032) was sent with 996,442 gas, 686 above the 995,756 it needs at the entry point's inner-call gas check; 995,755 reverts AA95.
- [EntryPoint.sol](https://etherscan.io/address/0x0000000071727de22e5e9d8baf0edac6f37da032#code) requires 63/64 of the gas left to cover the signed call limit, the paymaster's post-op limit and 10,000 (lines 327-330), else reverts AA95 (line 126).
- [K1MeeValidator.sol](https://etherscan.io/address/0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4#code) recovers the account's owner key (line 169, then EcdsaHelperLib line 34); that key, 0x6bde...c650, has no code.

## Reviewer notes

### Mechanism

handleOps validates the operation first: Nexus.validateUserOp takes the validator from the nonce (line 138), which for a zero validator is the immutable default; getDefaultValidator() answers K1MeeValidator, whose validateUserOp reads the owner (line 169) and recovers the hash with tryRecover (EcdsaHelperLib line 34). _executeUserOp then calls innerHandleOp with all the gas left (line 109); innerHandleOp requires gasleft()*63/64 to cover the signed callGasLimit, the paymaster's postOpGasLimit and 10,000 (lines 327-330), else reverts the INNER_OUT_OF_GAS marker and _executeUserOp reverts the bundle with AA95 (line 126). This bundle carries one operation: verificationGasLimit 82,500, callGasLimit 771,675, paymasterPostOpGasLimit 50,000, so 831,675 must be covered. An eth_call bisect at block 26,343,434 gives 995,756 as the least limit that passes and 995,755 reverting AA95, so the 996,442 sent left 686. The account's validateUserOp costs about 27,500 of its 82,500, so 3,100 more fits inside it, and the paymaster's code never calls the precompile. The surcharge on the cold recovery (3,100 under the study text, 2,900 under the amended text) raises the least limit to at least 998,656, above what was sent.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An account validation that runs out of its own 82,500 first: the account's validateUserOp costs about 27,500 gas, so the extra 3,100 fits inside it and the AA26 check (line 655) has the same room.
- Ruled out: A paymaster validation that grows: the paymaster's unverified code makes no call to the precompile (its only staticcall is balanceOf on the entry point), so EIP-8151 adds nothing there.
- Ruled out: A recovery that returns nothing: the owner key has no code at the block, so the recovery still returns it; only the price changes.
- Ruled out: A gas amount fixed in the code: the entry point forwards gas() to the inner call (line 109), so the sender's limit decides.
- Ruled out: The owner being warm: the transaction carries no access list, the owner is not its sender, and the calldata naming it runs after validation, so the recovery is cold.
- Ruled out: Another step of the bundle checking the same key: the operation's own callData carries a USDC receiveWithAuthorization from the owner, but it runs inside the operation's 771,675 call limit after the check, which the bundle does not exhaust (675,559 gas used in all).
- Ruled out: A published replay: the study's replay record holds no run of this transaction, so the card cites none and asks about the fix.

### Questions

- No replay of 0xd28c2eee with more gas is published, so that a higher limit fixes it rests on the entry point forwarding all its gas, with no run to show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
