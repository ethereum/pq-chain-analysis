---
id: usatokenpremainnet-bbf465b3-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose the signed permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its own account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbbf465b37bf3a3c76d7be0c11ad700dfecb28cdf'
  name: USATokenPremainnet
  code: verified
  code_url: https://etherscan.io/address/0xdefce4981522437cd555665e776c7ea6c911fa88#code
  proxy_of: '0xdefce4981522437cd555665e776c7ea6c911fa88'
  copies: 2
  family: 7497c1b52a0812e340ea4e52e5d54bde
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders to call approve directly once their accounts take real code, or upgrade permit to ask ERC-1271.
evidence_level: source
checks:
- id: permit-recover
  source: '0xdefce4981522437cd555665e776c7ea6c911fa88'
  file: contracts/solmate-erc20-upgradeable/SolmateERC20Upgradeable.sol
  line: 206
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xdefce4981522437cd555665e776c7ea6c911fa88'
  file: contracts/solmate-erc20-upgradeable/SolmateERC20Upgradeable.sol
  line: 207
  has: if (recoveredAddress == address(0) || recoveredAddress != owner) revert InvalidPermitSignature();
  says: the recovered address must be the holder named in the call; there is no other branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xdefce4981522437cd555665e776c7ea6c911fa88'
  file: contracts/solmate-erc20-upgradeable/SolmateERC20Upgradeable.sol
  line: 91
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: approve is a public function the holder calls directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-set
  source: '0xdefce4981522437cd555665e776c7ea6c911fa88'
  file: contracts/solmate-erc20-upgradeable/SolmateERC20Upgradeable.sol
  line: 93
  has: $.allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance with no signature
  for:
  - evidence-2
- id: test-name
  source: '0xdefce4981522437cd555665e776c7ea6c911fa88'
  file: contracts/ush/premainnet/USATokenPremainnet.sol
  line: 46
  has: erc20Storage.name = "Test XYA Token";
  says: the initializer of this code names the token as a test token
  for:
  - what
- id: upgrade-role
  source: '0xdefce4981522437cd555665e776c7ea6c911fa88'
  file: contracts/ush/USHTokenBase.sol
  line: 252
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(UPGRADER_ROLE) {}
  says: the holder of UPGRADER_ROLE can upgrade the code, so permit can be changed
  for:
  - action
- id: name-read
  call: '0xbbf465b37bf3a3c76d7be0c11ad700dfecb28cdf'
  fn: name()(string)
  args: []
  is: Test XYA Token
  says: the test initializer ran at this address
  for:
  - what
- id: proxy-init
  storage: '0xbbf465b37bf3a3c76d7be0c11ad700dfecb28cdf'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy has been initialized once (OpenZeppelin initializer slot)
  for:
  - what
- id: paused
  call: '0xbbf465b37bf3a3c76d7be0c11ad700dfecb28cdf'
  fn: paused()(bool)
  args: []
  is: false
  says: the token is not paused, so allowances set by permit can be spent
  for:
  - what
- id: no-1271
  bytecode: '0xdefce4981522437cd555665e776c7ea6c911fa88'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xdefce4981522437cd555665e776c7ea6c911fa88'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector shifted right one bit, as some compilers emit it
  for:
  - evidence-1
  - what
- id: impl-locked
  storage: '0xdefce4981522437cd555665e776c7ea6c911fa88'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x000000000000000000000000000000000000000000000000ffffffffffffffff'
  says: the implementation's initializers are disabled, so it is not set up on its own
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bbf465b3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Token holders whose accounts take real
    code lose the signed permit. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (SolmateERC20Upgradeable.sol:206-207) needs ecrecover == owner with no 1271 path; approve (:91-93) stays direct; neither overridden; name and paused=false read at block"
  claims: "c58cb15ca98b9868f8773d622dc62fa435d84a8f36176f050d73443f9ca3ce00"
related: []
---

## What happens

This test token lets a holder approve a spender directly or by an ECDSA-signed permit. Permit takes only a signature that recovers to the holder, so a holder whose account takes real code loses it but keeps approve. An EIP-7702 delegation keeps working. The token is set up and not paused.

## Evidence

- [permit](https://etherscan.io/address/0xdefce4981522437cd555665e776c7ea6c911fa88#code) recovers the signer with ecrecover and requires it to equal the holder; it never asks the holder's code.
- [approve](https://etherscan.io/address/0xdefce4981522437cd555665e776c7ea6c911fa88#code) sets the caller's allowance directly, with no signature.

## Reviewer notes

### Mechanism

The proxy delegates to the implementation. permit (SolmateERC20Upgradeable.sol, lines 175-211) checks the deadline (line 181), builds the EIP-712 digest with the holder's nonce (line 194), bounds s (line 202), recovers with ecrecover (line 206) and requires a non-zero result equal to owner (line 207), then sets the allowance (line 209). It has no pause modifier and no auth-manager check. approve (lines 91-97) sets the same allowance for msg.sender with no signature. Spending an allowance goes through transferFrom (USHTokenBase.sol, line 279), which needs the token unpaused. Upgrades are authorised by UPGRADER_ROLE (USHTokenBase.sol, line 252).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (lines 206-207), and the implementation's code has neither 1626ba7e nor 0b135d3f.
- Ruled out: a fixed gas amount: the recovery is a plain Solidity ecrecover, which forwards all gas.
- Ruled out: the implementation used alone: its constructor disables initializers (USATokenPremainnet.sol, line 17) and its initializer slot reads locked; this card is the proxy users call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
