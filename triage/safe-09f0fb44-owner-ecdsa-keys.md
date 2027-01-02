---
id: safe-09f0fb44-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x09f0fb4405e4445849519511a407e68f697d1822"
  name: "Safe"
  project: nexus
  label:
  code: verified
  code_url: https://etherscan.io/address/0x09f0fb4405e4445849519511a407e68f697d1822#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4494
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
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0x09f0fb4405e4445849519511a407e68f697d1822"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x09f0fb4405e4445849519511a407e68f697d1822"
  fn: "getOwners()(address[])"
  is: ["0x08b080eddf98eaa278bc21846aaa3441bbfde7b3", "0x43f4cd7d153701794ce25a01efd90ddc32ff8e8e", "0x87b2a7559d85f4653f13e6546a14189cd5455d45", "0x9063a2c78afd6c8a3510273d646111df67d6cb4b", "0x5c19b72747940f360b04bcf31d4455892055e530"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x08b080eddf98eaa278bc21846aaa3441bbfde7b3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x43f4cd7d153701794ce25a01efd90ddc32ff8e8e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x87b2a7559d85f4653f13e6546a14189cd5455d45"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x9063a2c78afd6c8a3510273d646111df67d6cb4b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x5c19b72747940f360b04bcf31d4455892055e530"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x09f0fb4405e4445849519511a407e68f697d1822"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x09f0fb4405e4445849519511a407e68f697d1822"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x09f0fb4405e4445849519511a407e68f697d1822"
  fn: "nonce()(uint256)"
  is: 79
  says: "the Safe has run 79 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x09f0fb4405e4445849519511a407e68f697d1822"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x09f0fb4405e4445849519511a407e68f697d1822"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xddc0f880ff6e4e22e4b74632fbb43ce4df6ccc5a"
  fn: "balanceOf(address)(uint256)"
  args: ["0x09f0fb4405e4445849519511a407e68f697d1822"]
  is: 1450934537876666350926034
  says: "the Safe holds 1,450,935 reUSDe"
  for: [what, evidence-3]
- id: taken
  call: "0x09f0fb4405e4445849519511a407e68f697d1822"
  data: "0x6a761202000000000000000000000000ddc0f880ff6e4e22e4b74632fbb43ce4df6ccc5a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001333f51a3c22e1be978d200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008233fb17871ba3791a9cab3e95b443e1bacc952852149373fff647322bf4c121e0791de948dac6968d5e2ddf28bbe7a71e7f47e68d5a10d9b05c7c0eea3fe811931b42c5557d2fdbbd45d13ead999e3fd6ef28c3ca9b6747ea0d85f1d62e97bae0767de157fa6ed46b2ea1879547d93659d35edd5f00850c5b53f3264cedbaee33d01c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x09f0fb4405e4445849519511a407e68f697d1822":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the reUSDe to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x09f0fb4405e4445849519511a407e68f697d1822"
  data: "0x6a761202000000000000000000000000ddc0f880ff6e4e22e4b74632fbb43ce4df6ccc5a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001333f51a3c22e1be978d200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008233fb17871ba3791a9cab3e95b443e1bacc952852149373fff647322bf4c121e0791de948dac6968d5e2ddf28bbe7a71e7f47e68d5a10d9b05c7c0eea3fe811931b42c5557d2fdbbd45d13ead999e3fd6ef28c3ca9b6747ea0d85f1d62e97bae0767de157fa6ed46b2ea1879547d93659d35edd5f00850c5b53f3264cedbaee33d01c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x09f0fb4405e4445849519511a407e68f697d1822"
  data: "0x6a761202000000000000000000000000ddc0f880ff6e4e22e4b74632fbb43ce4df6ccc5a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001333f51a3c22e1be978d200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008233fb17871ba3791a9cab3e95b443e1bacc952852149373fff647322bf4c121e0791de948dac6968d5e2ddf28bbe7a71e7f47e68d5a10d9b05c7c0eea3fe811931b42c5557d2fdbbd45d13ead999e3fd6ef28c3ca9b6747ea0d85f1d62e97bae0767de157fa6ed46b2ea1879547d93659d35edd5f00850c5b53f3264cedbaee33d01c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x09f0fb4405e4445849519511a407e68f697d1822":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x09f0fb4405e4445849519511a407e68f697d1822"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000008b080eddf98eaa278bc21846aaa3441bbfde7b3000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x09f0fb4405e4445849519511a407e68f697d1822"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x09f0fb4405e4445849519511a407e68f697d1822"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000008b080eddf98eaa278bc21846aaa3441bbfde7b3000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e33bb63c8dfc13220aad2c2c45f211180ba7b9e6/safe-cards/whose/group-n3.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: shared-1
  call: "0x51ad1265c8702c9e96ea61fe4088c2e22ed4418e"
  fn: "getOwners()(address[])"
  is: ["0x87b2a7559d85f4653f13e6546a14189cd5455d45", "0x8d38c81b7be9dbe7440d66b92d4ef529806baae7", "0x43f4cd7d153701794ce25a01efd90ddc32ff8e8e", "0x23e1b127fd62a4dbe64cc30bb30fffbfd71bcfc6", "0x9063a2c78afd6c8a3510273d646111df67d6cb4b"]
  says: "Safe 0x51ad1265 has three of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x51ad1265c8702c9e96ea61fe4088c2e22ed4418e"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: named-by
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e33bb63c8dfc13220aad2c2c45f211180ba7b9e6/money-owners/named-safes.md"
  says: "Nexus Mutual's deployment script names this Safe as operator of its vault for real-world insurance"
  for: [project, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [gnosissafe-51ad1265-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that two of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 1,450,935 reUSDe. Three of the same keys also open one more Safe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x09f0fb4405e4445849519511a407e68f697d1822#readProxyContract) needs two of its five owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [reUSDe](https://etherscan.io/address/0xddc0f880ff6e4e22e4b74632fbb43ce4df6ccc5a?a=0x09f0fb4405e4445849519511a407e68f697d1822) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x09f0fb4405e4445849519511a407e68f697d1822: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.01 ETH + 1 priced token = $4,494
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: USDC $4k. `value.usd` doesn't count reUSDe $2.07M, NXM $376k. DefiLlama prices the tokens that our list lacks, for the time of block 26,740,000 (2026-12-30 02:00 UTC).
- Shared keys: one forgery of three keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x51ad1265 (gnosissafe-51ad1265-owner-ecdsa-keys).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x09abbe42 ($430k). Nothing shows whose that is.
- Nexus Mutual's own script names this Safe as an operator of its vault for real-world insurance (named-by). That says what it does, not whose money it holds.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: amounts outside our price list now use the block's time and name their source (#7395).
