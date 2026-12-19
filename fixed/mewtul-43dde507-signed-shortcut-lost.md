---
id: mewtul-43dde507-signed-shortcut-lost
format: 2
title: mewtul holders lose permit and signed delegation once accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder who moves to real code; approve and delegate by direct call stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x43dde507b355b85482304bc4a0e360229b596d11'
  name: mewtul
  code: verified
  code_url: https://etherscan.io/address/0x2f8fa669a9fe1faecb24d59b02a36a5c8ea27e8b#code
  proxy_of: '0x2f8fa669a9fe1faecb24d59b02a36a5c8ea27e8b'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop working once their accounts take real code; they can call
  approve and delegate.
evidence_level: source
checks:
- id: impl
  storage: '0x43dde507b355b85482304bc4a0e360229b596d11'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002f8fa669a9fe1faecb24d59b02a36a5c8ea27e8b'
  says: the proxy runs the mewtul implementation at the block
  for:
  - what
- id: permitrec
  source: '0x2f8fa669a9fe1faecb24d59b02a36a5c8ea27e8b'
  file: mewtul.sol
  line: 4635
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permitcmp
  source: '0x2f8fa669a9fe1faecb24d59b02a36a5c8ea27e8b'
  file: mewtul.sol
  lines:
  - 4636
  - 4640
  has: _approve(owner, spender, value);
  says: permit reverts unless the signer is the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0x2f8fa669a9fe1faecb24d59b02a36a5c8ea27e8b'
  file: mewtul.sol
  line: 1712
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery calls the ecrecover builtin with all remaining gas
  for:
  - evidence-1
  - what
- id: dbsrec
  source: '0x2f8fa669a9fe1faecb24d59b02a36a5c8ea27e8b'
  file: mewtul.sol
  lines:
  - 5685
  - 5696
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-2
  - what
- id: dbsuse
  source: '0x2f8fa669a9fe1faecb24d59b02a36a5c8ea27e8b'
  file: mewtul.sol
  line: 5703
  has: _delegate(signer, delegatee);
  says: delegateBySig moves the recovered signer's votes
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  call: '0x43dde507b355b85482304bc4a0e360229b596d11'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0xc2a397a668151db4a04fa11f66d27ec36d09df80'
  is: true
  says: a holder can approve by direct call at the block
  for:
  - action
  - justification
  - what
- id: delegate
  source: '0x2f8fa669a9fe1faecb24d59b02a36a5c8ea27e8b'
  file: mewtul.sol
  lines:
  - 5677
  - 5679
  has: _delegate(account, delegatee);
  says: a holder can delegate its own votes by direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: taxnone
  call: '0x43dde507b355b85482304bc4a0e360229b596d11'
  fn: taxHandler()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no tax handler is set at the block
  for:
  - what
- id: taxcall
  source: '0x2f8fa669a9fe1faecb24d59b02a36a5c8ea27e8b'
  file: mewtul.sol
  line: 7172
  has: return taxHandler.calculateTax(from, to, amount);
  says: a transfer of 100 base units or more asks the tax handler
  for:
  - what
- id: xferbig
  call: '0x43dde507b355b85482304bc4a0e360229b596d11'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000000000000000000'
  from: '0xc2a397a668151db4a04fa11f66d27ec36d09df80'
  override:
    '0x43dde507b355b85482304bc4a0e360229b596d11':
      stateDiff:
        '0x4e6d16c63db886838b762d1b6c0299da34fc72a8c946c6060cde56d15fa72143': '0x000000000000000000000000000000000000000000000000ffffffffffffffff'
  reverts: true
  says: with a balance given to a holder, a transfer of one token reverts at the block
  for:
  - what
- id: xfersmall
  call: '0x43dde507b355b85482304bc4a0e360229b596d11'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '99'
  from: '0xc2a397a668151db4a04fa11f66d27ec36d09df80'
  override:
    '0x43dde507b355b85482304bc4a0e360229b596d11':
      stateDiff:
        '0x4e6d16c63db886838b762d1b6c0299da34fc72a8c946c6060cde56d15fa72143': '0x000000000000000000000000000000000000000000000000ffffffffffffffff'
  is: true
  says: with the same balance, a transfer of 99 base units succeeds
  for:
  - what
- id: settax
  source: '0x2f8fa669a9fe1faecb24d59b02a36a5c8ea27e8b'
  file: mewtul.sol
  line: 7163
  has: function setTaxHandler(address _taxHandler) public onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the default admin can set the tax handler
  for:
  - what
- id: adminrole
  call: '0x43dde507b355b85482304bc4a0e360229b596d11'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xc2a397a668151db4a04fa11f66d27ec36d09df80'
  is: true
  says: the treasury account holds the default admin role at the block
  for:
  - what
- id: adminlive
  nonce: '0xc2a397a668151db4a04fa11f66d27ec36d09df80'
  min: 29
  says: the admin account has sent 29 transactions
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
- who: r-43dde507b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: mewtul token proxy (implementation 0x2f8fa669), 1e28 supply: permit and delegateBySig are ECDSA only,
    approve and delegate stay open, not paused: PQ-19 INFORMATIONAL notice. Refuter agreed. No correction by the
    reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig require ECDSA.recover to name the owner/signer (mewtul.sol:4635-4636, 5696-5703); approve call at block and delegate (5677) keep the direct acts"
  claims: "75c3b9887adc44c1dfc2938394bf7fe09929124d65920e505217d17df84b354f"
related: []
---

## What happens

mewtul lets holders approve by signed permit and delegate votes by signature. Both use ECDSA: a holder whose account takes real code loses them (an EIP-7702 delegation still works); approve and delegate stay open. No tax handler is set, so transfers of 100 base units or more revert.

## Evidence

- [permit](https://etherscan.io/address/0x2f8fa669a9fe1faecb24d59b02a36a5c8ea27e8b#code) recovers the signer with ecrecover and reverts unless it equals the owner named in the call.
- [delegateBySig](https://etherscan.io/address/0x2f8fa669a9fe1faecb24d59b02a36a5c8ea27e8b#code) delegates the recovered signer's votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

The address is an ERC1967 proxy whose implementation slot names 0x2f8fa669 (mewtul, OpenZeppelin upgradeable ERC20 with Permit and Votes, UUPS). permit (lines 4618-4641) builds the EIP-712 digest, calls ECDSA.recover (line 4635), which uses the ecrecover builtin with all gas (line 1712), and reverts unless the signer equals owner (line 4636); then it sets the allowance. delegateBySig (lines 5685-5704) recovers the signer the same way, checks its nonce and calls _delegate(signer, delegatee) (line 5703). Neither asks a signer with code through ERC-1271. Under EIP-8151 the recovery returns nothing for an account with real code, so ECDSA.recover reverts and both fail for that holder. approve (line 693) and delegate (lines 5677-5680) do the same acts for the caller. State at the block: taxHandler() is zero, and _update calls taxHandler.calculateTax for transfers of 100 base units or more (lines 7172, 7234), so such transfers revert; a call with an overridden balance shows it. setTaxHandler (line 7163) needs DEFAULT_ADMIN_ROLE, held by the treasury EOA 0xc2a397a6 (nonce 29), which also holds UPGRADER_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin, which forwards all gas (line 1712).
- Ruled out: an ERC-1271 path in permit or delegateBySig: none in those functions (lines 4618-4641, 5685-5704).
- Ruled out: a lock: approve and delegate act for msg.sender with no signature; a direct approve call from the treasury returns true at the block.
- Ruled out: other addresses running this code: the copies table lists this proxy as the one runner of implementation 0x2f8fa669; the implementation's constructor disables its initializers.
- Ruled out: a pause: paused() is false at the block, and permit does not pass through the pause check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
