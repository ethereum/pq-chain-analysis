---
id: governancetoken-949f5b61-signed-shortcut-lost
format: 2
title: Protocol Guild members lose signed delegation when their account has real code
status: confirmed
severity: INFORMATIONAL
justification: A member loses only the signed way to delegate, only by moving its own account to real code; a direct
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x949f5b6183aa74272ddad7f8f8dc309f8186e858'
  name: GovernanceToken
  project: protocol-guild
  code: verified
  code_url: https://etherscan.io/address/0xdcd85e6e7c2ff3c7b6be2bfb33b2d7c99e481bc6#code
  proxy_of: '0xdcd85e6e7c2ff3c7b6be2bfb33b2d7c99e481bc6'
  copies: 2
  family: 74c9990b138df69155ebf5d9b2f263cb
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 229
impact: liveness
action: Tell members that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: source
checks:
- id: name
  call: '0x949f5b6183aa74272ddad7f8f8dc309f8186e858'
  fn: name()(string)
  is: ProtocolGuild
  says: the token at this address is named ProtocolGuild
  for:
  - project
  - what
- id: domain
  source: '0xdcd85e6e7c2ff3c7b6be2bfb33b2d7c99e481bc6'
  file: src/GovernanceToken.sol
  line: 72
  has: __EIP712_init("Protocol Guild Membership", "1");
  says: the signing domain the token was initialized with names Protocol Guild
  for:
  - project
  - what
- id: impl
  storage: '0x949f5b6183aa74272ddad7f8f8dc309f8186e858'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xdcd85e6e7c2ff3c7b6be2bfb33b2d7c99e481bc6'
  says: the EIP-1967 implementation slot names the GovernanceToken implementation whose code and source the checks
    read
  for:
  - notes
- id: by-fn
  selector: '0xdcd85e6e7c2ff3c7b6be2bfb33b2d7c99e481bc6'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0xdcd85e6e7c2ff3c7b6be2bfb33b2d7c99e481bc6'
  fn: delegate(address)
  says: the implementation's code has a direct delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: by-body
  source: '0xdcd85e6e7c2ff3c7b6be2bfb33b2d7c99e481bc6'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 165
  - 184
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer from the typed Delegation message
  for:
  - action
  - evidence-1
  - what
- id: by-delegates
  source: '0xdcd85e6e7c2ff3c7b6be2bfb33b2d7c99e481bc6'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 183
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-1
  - what
- id: delegate-body
  source: '0xdcd85e6e7c2ff3c7b6be2bfb33b2d7c99e481bc6'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 157
  - 160
  has: address account = _msgSender();
  says: delegate acts on the caller's own account, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: write
  source: '0xdcd85e6e7c2ff3c7b6be2bfb33b2d7c99e481bc6'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 194
  has: $._delegatee[account] = delegatee;
  says: the delegate is recorded here, for the account the two functions name
  for:
  - notes
- id: ecdsa
  source: '0xdcd85e6e7c2ff3c7b6be2bfb33b2d7c99e481bc6'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover, so the change's rule for a signer with real code applies here
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xdcd85e6e7c2ff3c7b6be2bfb33b2d7c99e481bc6'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdcd85e6e7c2ff3c7b6be2bfb33b2d7c99e481bc6'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector either
  for:
  - notes
- id: sig-live
  call: '0x949f5b6183aa74272ddad7f8f8dc309f8186e858'
  data: '0xc3cda520000000000000000000000000a136c9b7888529634e73dfddbde26fded06781620000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006cde4307000000000000000000000000000000000000000000000000000000000000001bef755c68d7967ba9599d48e114442dd8fb22da3ed53667070c5cfae9f06cc01704e5c982a34a0a26fe46a2b0409cd2ef451335a53d9f7679111ca0773434886e'
  is: 0x
  says: a delegation signed by a fresh key is accepted at the block
  for:
  - evidence-3
- id: sig-signer
  call: '0x949f5b6183aa74272ddad7f8f8dc309f8186e858'
  data: '0xc3cda520000000000000000000000000a136c9b7888529634e73dfddbde26fded06781620000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000006cde4307000000000000000000000000000000000000000000000000000000000000001cc2166301e95cb585a28c0a61727a6e1fb5c3ec4430eff48b2dcd2dae8324ba1a54281281a1765b3267f5a7c2bda0fa7469a3d0909e80a13533a722ca6867a64e'
  reverts_with: '0x752d88c0000000000000000000000000a136c9b7888529634e73dfddbde26fded06781620000000000000000000000000000000000000000000000000000000000000000'
  says: the revert names the fresh key and its nonce 0, so the recovered address is that key
  for:
  - evidence-3
- id: fresh-code
  code: '0xa136c9b7888529634e73dfddbde26fded0678162'
  is: empty
  says: the key that signed the trial holds no code
  for:
  - notes
- id: fresh-nonce
  call: '0x949f5b6183aa74272ddad7f8f8dc309f8186e858'
  fn: nonces(address)(uint256)
  args:
  - '0xa136c9b7888529634e73dfddbde26fded0678162'
  is: 0
  says: that key's token nonce is 0
  for:
  - notes
- id: supply
  call: '0x949f5b6183aa74272ddad7f8f8dc309f8186e858'
  fn: getPastTotalSupply(uint256)(uint256)
  args:
  - 26438998
  is: 190
  says: 190 membership voting units exist at the block
  for:
  - evidence-3
- id: votes
  call: '0x949f5b6183aa74272ddad7f8f8dc309f8186e858'
  fn: getVotes(address)(uint256)
  args:
  - '0x9310e2b740855834a0cD4224Ab5EF80e10356350'
  is: 7
  says: a delegate holds 7 votes given by members
  for:
  - notes
- id: delegated
  call: '0x949f5b6183aa74272ddad7f8f8dc309f8186e858'
  fn: delegates(address)(address)
  args:
  - '0x9Bee5b17Eb847744b6a81Ee935409739F91c722c'
  is: '0x9310e2b740855834a0cD4224Ab5EF80e10356350'
  says: a member has delegated its unit
  for:
  - evidence-3
- id: direct-code-caller
  call: '0x949f5b6183aa74272ddad7f8f8dc309f8186e858'
  fn: delegate(address)()
  args:
  - '0xa136c9b7888529634e73dfddbde26fded0678162'
  from: '0x949f5b6183aa74272ddad7f8f8dc309f8186e858'
  is: 0x
  says: a caller that has code can delegate its own account
  for:
  - what
- id: upgrade
  source: '0xdcd85e6e7c2ff3c7b6be2bfb33b2d7c99e481bc6'
  file: src/GovernanceToken.sol
  line: 239
  has: _authorizeUpgrade(address newImplementation) internal override onlyRole(UPGRADER_ROLE)
  says: a new implementation needs UPGRADER_ROLE, so the proxy's code can be replaced
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-949f5b61, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-19, INFORMATIONAL: this 163-byte EIP-1967 proxy runs the Protocol Guild membership token, whose
    delegateBySig (VotesUpgradeable.sol 165-184) recovers the delegator with ECDSA and requires it to equal the
    account named in the call; delegate (157-160, 194) is the same act without a signature, so a member whose account
    takes real code loses only the signed path. The path is live at the block: a fresh code-free key''s delegation
    is accepted, and its second signature over the wrong nonce reverts naming that key with nonce 0, which pins
    the recovered address to it. Neither ERC-1271 selector is in the implementation, and the proxy holds $0. The
    project is named from the token''s own name (ProtocolGuild) and the verified __EIP712_init line (GovernanceToken.sol
    72), not from an explorer label. The refuter agreed with no objection and re-ran the delegation, the twin and
    the slot itself. The proxy stands for 2 addresses with the same code; the card is this proxy alone. The upgrade
    admin is left empty because who holds UPGRADER_ROLE needs logs this lane cannot read.'
- who: "reader-63"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: delegateBySig recovers the delegator with ECDSA.recover and calls _delegate(signer, delegatee) without asking the account (VotesUpgradeable.sol 165-184), delegate calls _delegate(msg.sender, delegatee) as the direct twin, a fresh code-free key's delegation is accepted at the block and its wrong-nonce message reverts naming that key, and the proxy runs the implementation through the EIP-1967 slot."
  claims: "3702b0f5f7b22909523eb9ea513a5152beb15dc13f3abde88962f8b48faf41a0"
related: []
---

## What happens

Protocol Guild's membership token lets a member delegate its voting units with an off-chain signature or with a direct call. A member whose account takes real code loses the signature; an EIP-7702 delegation keeps working, and the account can still call delegate itself.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xdcd85e6e7c2ff3c7b6be2bfb33b2d7c99e481bc6#code) recovers the signer with ECDSA and delegates that signer's votes; it never asks the account.
- [delegate](https://etherscan.io/address/0xdcd85e6e7c2ff3c7b6be2bfb33b2d7c99e481bc6#code) lets the account itself delegate its own voting units, with no signature.
- The token is in use: 190 voting units exist and a member has delegated; a delegation signed by a fresh key is accepted ([the token](https://etherscan.io/address/0x949f5b6183aa74272ddad7f8f8dc309f8186e858#code)).

## Reviewer notes

### Mechanism

delegateBySig (VotesUpgradeable.sol, lines 165-184) checks block.timestamp <= expiry, recovers the signer from the EIP-712 Delegation digest with ECDSA.recover, uses the signer's nonce and calls _delegate(signer, delegatee). delegate (lines 157-160) calls _delegate(_msgSender(), delegatee). _delegate (191-198) writes $._delegatee[account] and moves balanceOf(account) voting units, so each acts on the account the signature or the caller names. The only write to the delegate record (line 194) has these two callers (159, 183); GovernanceToken adds no setter, no pause and no ERC-1271, and has no transfer function. Guards on the signed path: the signature's expiry and the signer's nonce, both per signature. Simulated at block 26,438,999 with a fresh key 0xA136c9b7888529634E73DfDDBdE26FdeD0678162 (no code, token nonce 0): a Delegation over nonce 0 is accepted, and the same key's message over nonce 7 reverts InvalidAccountNonce(0xA136...8162, 0), which pins the recovered address to that key. The proxy runs this implementation (EIP-1967 slot) and a new one needs UPGRADER_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: neither isValidSignature selector is in the code and no source file defines one.
- Ruled out: a function that sets a delegate for another account: the only write to the delegate record (line 194) is reached from delegate (line 159) and delegateBySig (line 183).
- Ruled out: an unused or dormant address: the proxy is initialized (ProtocolGuild/PGUILD), 190 voting units exist at block 26,438,998, member 0x9Bee5b17Eb847744b6a81Ee935409739F91c722c delegated to 0x9310e2b740855834a0cD4224Ab5EF80e10356350 (7 votes), and the study counts 229 calls in the 90 days before the block.
- Ruled out: the signed path being closed: a fresh key's delegation is accepted at the block, and there is no pause, cap or window.
- Ruled out: a gas amount fixed in the code: the recovery is a plain ecrecover in ECDSA.recover with no gas argument, so it forwards all gas.
- Ruled out: a signature another party holds and the contract checks later: it is checked and used in the same call, so this is a notice.
- Ruled out: one other address runs this code (2 in the family); this card is this proxy alone, and the implementation is not used on its own.
- Ruled out: the direct twin being missing: delegate sets the caller's own delegate with no signature, and a caller that has code is accepted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
