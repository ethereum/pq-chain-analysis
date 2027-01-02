---
id: safe-a998a89b-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of this 2-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xa998a89bc88d3e3e93dcd86455a1182f83433bfd"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa998a89bc88d3e3e93dcd86455a1182f83433bfd#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1977506
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: checked
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: exec
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 203
  has: success = execute(to, value, data, operation,
  says: execTransaction then executes any call with any value
  for: [what, justification]
- id: ecdsa
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ordinary signature slot is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: owner-match
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 331
  has: owners[currentOwner] != address(0)
  says: the recovered address only has to be a current owner; the owner's account is not asked
  for: [what, evidence-1, justification]
- id: legacy-1271
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 315
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: legacy-magic
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the answer expected is the legacy magic 0x20c13b0b
  for: [action, notes]
- id: legacy-bytecode
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 6320c13b0b
  says: the singleton pushes the legacy selector 0x20c13b0b
  for: [action, notes]
- id: no-final-1271
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton
  for: [action, notes]
- id: swap
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized
  says: swapOwner replaces an owner, through a call by the Safe itself
  for: [action, justification]
- id: swap-set
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  lines:
  - 107
  - 109
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for: [action]
- id: self-call
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: owner changes need a Safe transaction, so two owners approve them
  for: [action, justification]
- id: threshold
  call: "0xa998a89bc88d3e3e93dcd86455a1182f83433bfd"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xa998a89bc88d3e3e93dcd86455a1182f83433bfd"
  fn: "getOwners()(address[])"
  is: ["0xa53a13a80d72a855481de5211e7654fabdfe3526", "0xa0af84540d35a93ea670f4b6f996ff5d4dd379a4", "0x41fc3181302407d27bb517f66f476fb2007e1cc0"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xa53a13a80d72a855481de5211e7654fabdfe3526"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xa0af84540d35a93ea670f4b6f996ff5d4dd379a4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x41fc3181302407d27bb517f66f476fb2007e1cc0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xa998a89bc88d3e3e93dcd86455a1182f83433bfd"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xa998a89bc88d3e3e93dcd86455a1182f83433bfd"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xa998a89bc88d3e3e93dcd86455a1182f83433bfd"
  fn: "nonce()(uint256)"
  is: 50
  says: "the Safe has run 50 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xa998a89bc88d3e3e93dcd86455a1182f83433bfd"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xa998a89bc88d3e3e93dcd86455a1182f83433bfd"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x4579a27af00a62c0eb156349f31b345c08386419"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa998a89bc88d3e3e93dcd86455a1182f83433bfd"]
  is: 11992821264958440805666336
  says: "the Safe holds 11,992,821 aEthsUSDe"
  for: [what, evidence-3]
- id: taken
  call: "0xa998a89bc88d3e3e93dcd86455a1182f83433bfd"
  data: "0x6a7612020000000000000000000000004579a27af00a62c0eb156349f31b345c083864190000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000054a7124a83a59fd6c0780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000826b3362f23c29fe8e8dc831eb03e7461d0876426abdc3f73ed2477628f03389202026b9cc7570918d0519d9c90e87fb5379b828862b1d1d7781c42fa828051c2f1c23eb3f073b28070e9b2850bfe88ab5693abcda60c0717473c786754efe80c80b038507551f40a1bf932f5eea6f4dd49c7bb131e321ceaaab970ae3d1d1680dcb1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa998a89bc88d3e3e93dcd86455a1182f83433bfd":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 399,761 of the aEthsUSDe to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xa998a89bc88d3e3e93dcd86455a1182f83433bfd"
  data: "0x6a7612020000000000000000000000004579a27af00a62c0eb156349f31b345c083864190000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000054a7124a83a59fd6c0780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000826b3362f23c29fe8e8dc831eb03e7461d0876426abdc3f73ed2477628f03389202026b9cc7570918d0519d9c90e87fb5379b828862b1d1d7781c42fa828051c2f1c23eb3f073b28070e9b2850bfe88ab5693abcda60c0717473c786754efe80c80b038507551f40a1bf932f5eea6f4dd49c7bb131e321ceaaab970ae3d1d1680dcb1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xa998a89bc88d3e3e93dcd86455a1182f83433bfd"
  data: "0x6a7612020000000000000000000000004579a27af00a62c0eb156349f31b345c083864190000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000054a7124a83a59fd6c0780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000826b3362f23c29fe8e8dc831eb03e7461d0876426abdc3f73ed2477628f03389202026b9cc7570918d0519d9c90e87fb5379b828862b1d1d7781c42fa828051c2f1c23eb3f073b28070e9b2850bfe88ab5693abcda60c0717473c786754efe80c80b038507551f40a1bf932f5eea6f4dd49c7bb131e321ceaaab970ae3d1d1680dcb1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa998a89bc88d3e3e93dcd86455a1182f83433bfd":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xa998a89bc88d3e3e93dcd86455a1182f83433bfd"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a53a13a80d72a855481de5211e7654fabdfe3526000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xa998a89bc88d3e3e93dcd86455a1182f83433bfd"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xa998a89bc88d3e3e93dcd86455a1182f83433bfd"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a53a13a80d72a855481de5211e7654fabdfe3526000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xa998a89bc88d3e3e93dcd86455a1182f83433bfd"]
  is: [1516876007241652, 1320442472940939, 44745933576547, 9200, 9000, 1056862343691620397]
  says: "Aave counts $15.2M of this Safe's deposits and $13.2M of its debt"
  for: [what, justification, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take what it holds, above all 11,992,821 aEthsUSDe, less the $13.2M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xa998a89bc88d3e3e93dcd86455a1182f83433bfd#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send 399,761 [aEthsUSDe](https://etherscan.io/address/0x4579a27af00a62c0eb156349f31b345c08386419?a=0xa998a89bc88d3e3e93dcd86455a1182f83433bfd) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xa998a89bc88d3e3e93dcd86455a1182f83433bfd: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.10 ETH + 2 priced tokens = $1,977,506, of it $1,977,307 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 11,992,821 aEthsUSDe ($15.2M), 399,634 0x64866d08 staked in 0x64866d08 ($0.9M), 230,189,835 hOHM ($0.4M), Uniswap positions worth $0.2M ($0.2M), 11,555 sINV ($46k). It owes $13.2M to Aave. `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- Aave counts $15.2M of deposits against $13.2M of debt, so $2.0M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and every token with a DefiLlama price at the block. The owners paid in $2.8M and took out $647k. The position it holds, 11,992,821 aEthsUSDe, came from 0xaf9b98d2, an account that no check ties to an owner. The two then traded back and forth, and that account has taken out more than it paid in. So nothing shows whose the rest is.

### Questions

- Whose money is it: the owners' own, or held for others? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: who paid in read; `whose` stays open (#6881).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
