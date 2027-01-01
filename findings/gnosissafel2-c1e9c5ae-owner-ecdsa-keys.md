---
id: gnosissafel2-c1e9c5ae-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xc1e9c5ae1f3a092ae9eff4141da9865afa3f6c59"
  name: "GnosisSafeL2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc1e9c5ae1f3a092ae9eff4141da9865afa3f6c59#code
  proxy_of: "0x3e5c63644e683549055b9be8653de26e0b4cd36e"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2828142
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0xc1e9c5ae1f3a092ae9eff4141da9865afa3f6c59"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xc1e9c5ae1f3a092ae9eff4141da9865afa3f6c59"
  fn: "getOwners()(address[])"
  is: ["0x7a07cf9f510f17a84b0688124878669df744f757", "0xb0848f3855d0f0f944db975c7ed0316084e68827", "0x13fc061c2105bef73711d63e5b5f3af97015865a"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x7a07cf9f510f17a84b0688124878669df744f757"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xb0848f3855d0f0f944db975c7ed0316084e68827"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x13fc061c2105bef73711d63e5b5f3af97015865a"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xc1e9c5ae1f3a092ae9eff4141da9865afa3f6c59"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xc1e9c5ae1f3a092ae9eff4141da9865afa3f6c59"
  slot: "0x0"
  is: "0x0000000000000000000000003e5c63644e683549055b9be8653de26e0b4cd36e"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xc1e9c5ae1f3a092ae9eff4141da9865afa3f6c59"
  fn: "nonce()(uint256)"
  is: 17
  says: "the Safe has run 17 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xc1e9c5ae1f3a092ae9eff4141da9865afa3f6c59"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xc1e9c5ae1f3a092ae9eff4141da9865afa3f6c59"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xc1e9c5ae1f3a092ae9eff4141da9865afa3f6c59"]
  is: 1837069201343976046782
  says: "the Safe holds 1,837 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0xc1e9c5ae1f3a092ae9eff4141da9865afa3f6c59"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000639674e1699e4000be0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082bab62c4b97227e6c30be1084d8c3e71417ac9aac9a1103102f536d3f9909993356ef53e1e061af728289caaba5f6eb5213d3b1395f2816f9145f38ed3972b6d91b5ad61d77985ffd34d9db59ef162f92d67bb0db989bef22088752fd49cb9e1a6917bc7eca108932e5a01324acb151430ffc7f0651c563542b4847496ac4694d431b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc1e9c5ae1f3a092ae9eff4141da9865afa3f6c59":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xc1e9c5ae1f3a092ae9eff4141da9865afa3f6c59"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000639674e1699e4000be0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082bab62c4b97227e6c30be1084d8c3e71417ac9aac9a1103102f536d3f9909993356ef53e1e061af728289caaba5f6eb5213d3b1395f2816f9145f38ed3972b6d91b5ad61d77985ffd34d9db59ef162f92d67bb0db989bef22088752fd49cb9e1a6917bc7eca108932e5a01324acb151430ffc7f0651c563542b4847496ac4694d431b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xc1e9c5ae1f3a092ae9eff4141da9865afa3f6c59"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000639674e1699e4000be0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082bab62c4b97227e6c30be1084d8c3e71417ac9aac9a1103102f536d3f9909993356ef53e1e061af728289caaba5f6eb5213d3b1395f2816f9145f38ed3972b6d91b5ad61d77985ffd34d9db59ef162f92d67bb0db989bef22088752fd49cb9e1a6917bc7eca108932e5a01324acb151430ffc7f0651c563542b4847496ac4694d431b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc1e9c5ae1f3a092ae9eff4141da9865afa3f6c59":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xc1e9c5ae1f3a092ae9eff4141da9865afa3f6c59"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007a07cf9f510f17a84b0688124878669df744f757000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xc1e9c5ae1f3a092ae9eff4141da9865afa3f6c59"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xc1e9c5ae1f3a092ae9eff4141da9865afa3f6c59"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007a07cf9f510f17a84b0688124878669df744f757000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/12eb63b50c413315df3859f93c50e025d6c28290/safe-cards/whose/group-5.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks ecdsa/member (GnosisSafe.sol:299,301), threshold 2, owners 3 (delegations), no-modules, no-guard, taken/refused/one-short, swap-run settle every claim; no card for this address"
  claims: "4dc47059934f7fb81c0c45f6b61e92e30986902793c5032e3fc2e29da3aff95c"
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 1,837 ETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x3e5c63644e683549055b9be8653de26e0b4cd36e#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xc1e9c5ae1f3a092ae9eff4141da9865afa3f6c59#readProxyContract) needs two of its three owners; all of them carry an EIP-7702 delegation.
- In a simulation, two test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0xc1e9c5ae1f3a092ae9eff4141da9865afa3f6c59) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x3e5c63644e683549055b9be8653de26e0b4cd36e
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xc1e9c5ae1f3a092ae9eff4141da9865afa3f6c59: not verified; Etherscan shows only a Similar Match of 0xdab5dc22350f9a6aff03cf3d9341aad0ba42d2a6, a lead
- Sourcify for 0x3e5c63644e683549055b9be8653de26e0b4cd36e: verified, name GnosisSafeL2
- value at block 26,740,000: 1,837.07 ETH + 4 priced tokens = $2,828,142
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: ETH $2.83M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0xb0848f38 paid in $1.7M; the owners took out $6.4M. 0x4b8bbb53, a wallet contract tied to the owners, paid in $6.3M; where that came from isn't read, so it doesn't count as theirs. No owner was ever removed. Of what it holds today, 5 to 39% is the owners' by three ways of counting. The rest came from other accounts, the most from 0x4b8bbb53 ($6.3M), 0x28c6c062 ($2.4M); nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-01: confirmed for #7346; its name and code read with a working source lookup.
