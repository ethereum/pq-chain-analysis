---
id: gnosissafe-8e1aff4f-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x8e1aff4fe98129edbe423aca6a3af51b4de2af09"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8e1aff4fe98129edbe423aca6a3af51b4de2af09#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1683964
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
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0x8e1aff4fe98129edbe423aca6a3af51b4de2af09"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x8e1aff4fe98129edbe423aca6a3af51b4de2af09"
  fn: "getOwners()(address[])"
  is: ["0x33763dbdd866d483a47d0fc0136553badba0c196", "0x9d274550ea01c78670857419e5513736f1732945", "0x1da26dc123fbfe13077dadf80bda2bc38d783857", "0xac1f587b48219bb3cc837615857ac92824e648e1", "0x6fb6a7b5629a903c5679de4a8d2ffedb52749521"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x33763dbdd866d483a47d0fc0136553badba0c196"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x9d274550ea01c78670857419e5513736f1732945"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x1da26dc123fbfe13077dadf80bda2bc38d783857"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xac1f587b48219bb3cc837615857ac92824e648e1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x6fb6a7b5629a903c5679de4a8d2ffedb52749521"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x8e1aff4fe98129edbe423aca6a3af51b4de2af09"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x8e1aff4fe98129edbe423aca6a3af51b4de2af09"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x8e1aff4fe98129edbe423aca6a3af51b4de2af09"
  fn: "nonce()(uint256)"
  is: 28
  says: "the Safe has run 28 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x8e1aff4fe98129edbe423aca6a3af51b4de2af09"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x8e1aff4fe98129edbe423aca6a3af51b4de2af09"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xc944e90c64b2c07662a292be6244bdf05cda44a7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8e1aff4fe98129edbe423aca6a3af51b4de2af09"]
  is: 97000000000000000000000000
  says: "the Safe holds 97,000,000 GRT"
  for: [what, evidence-3]
- id: taken
  call: "0x8e1aff4fe98129edbe423aca6a3af51b4de2af09"
  data: "0x6a761202000000000000000000000000c944e90c64b2c07662a292be6244bdf05cda44a70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000503c8c895ba60a010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c384c397797822625194b07686d1868c854a8cc329c68948d89eff1c1e935387ee3eb14287b73f9ff0b15277133a5e56ffaf859d88e4ffb8ff939e8b014979b3591cd57885a942e441277572cd8c0c37fe60b3e9b9c331c98a527e971ea074e88a3c489c4a1079e77c644d3afea60c65714ae60d4570c785a792596852f34dd5bf931c2cc1afcfae2615ec2fcbee71228813258b9721372969b21737099dcafffe2bfd7c102291c3e075e851f8ac4f1ca37284419c1efa77b570145857ce76fba3cdd51c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8e1aff4fe98129edbe423aca6a3af51b4de2af09":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the GRT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x8e1aff4fe98129edbe423aca6a3af51b4de2af09"
  data: "0x6a761202000000000000000000000000c944e90c64b2c07662a292be6244bdf05cda44a70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000503c8c895ba60a010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c384c397797822625194b07686d1868c854a8cc329c68948d89eff1c1e935387ee3eb14287b73f9ff0b15277133a5e56ffaf859d88e4ffb8ff939e8b014979b3591cd57885a942e441277572cd8c0c37fe60b3e9b9c331c98a527e971ea074e88a3c489c4a1079e77c644d3afea60c65714ae60d4570c785a792596852f34dd5bf931c2cc1afcfae2615ec2fcbee71228813258b9721372969b21737099dcafffe2bfd7c102291c3e075e851f8ac4f1ca37284419c1efa77b570145857ce76fba3cdd51c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x8e1aff4fe98129edbe423aca6a3af51b4de2af09"
  data: "0x6a761202000000000000000000000000c944e90c64b2c07662a292be6244bdf05cda44a70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000503c8c895ba60a010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c384c397797822625194b07686d1868c854a8cc329c68948d89eff1c1e935387ee3eb14287b73f9ff0b15277133a5e56ffaf859d88e4ffb8ff939e8b014979b3591cd57885a942e441277572cd8c0c37fe60b3e9b9c331c98a527e971ea074e88a3c489c4a1079e77c644d3afea60c65714ae60d4570c785a792596852f34dd5bf931c2cc1afcfae2615ec2fcbee71228813258b9721372969b21737099dcafffe2bfd7c102291c3e075e851f8ac4f1ca37284419c1efa77b570145857ce76fba3cdd51c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8e1aff4fe98129edbe423aca6a3af51b4de2af09":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x8e1aff4fe98129edbe423aca6a3af51b4de2af09"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000033763dbdd866d483a47d0fc0136553badba0c196000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x8e1aff4fe98129edbe423aca6a3af51b4de2af09"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x8e1aff4fe98129edbe423aca6a3af51b4de2af09"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000033763dbdd866d483a47d0fc0136553badba0c196000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/051de587b0ab9f9f1426e62d636b087b163929cf/safe-cards/whose/group-b1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d52f-eadc-74e7-8487-8ae3bde8a32b, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 3 of 5 plain-key owners read, no module or guard; owner-key run moves the 97M GRT; swapOwner run; whose: owners 23.9-27.6% of holdings"
  claims: "ac0684a33b26fe38b786282d5b804dc5c759783c730ac3b0d0bfbbea988e0fed"
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 97,000,000 GRT.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x8e1aff4fe98129edbe423aca6a3af51b4de2af09#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [GRT](https://etherscan.io/address/0xc944e90c64b2c07662a292be6244bdf05cda44a7?a=0x8e1aff4fe98129edbe423aca6a3af51b4de2af09) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x8e1aff4fe98129edbe423aca6a3af51b4de2af09: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 7.29 ETH + 7 priced tokens = $1,683,964, of it $296,911 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: GRT $1.27M, aEthWETH $296k, USDC $84k, USDT $22k, ETH $11k. `value.usd` doesn't count MANA $545k. That price is DefiLlama's for the time of block 26,740,000 (2026-12-30 02:00 UTC).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x6fb6a7b5 paid in $1.2M; the owners took out nothing. No owner was ever removed. Of what it holds today, 24 to 28% is the owners' by three ways of counting. The rest came from other accounts, the most from 0xf4fbd5dc ($2.3M), 0x2328f85f ($2.3M), 0xf53c7460 ($1.6M); nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
