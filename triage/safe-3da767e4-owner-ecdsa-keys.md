---
id: safe-3da767e4-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-7 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x3da767e41e159a96a3e3b409c2f4f6f60599e230"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3da767e41e159a96a3e3b409c2f4f6f60599e230#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2158016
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
  call: "0x3da767e41e159a96a3e3b409c2f4f6f60599e230"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x3da767e41e159a96a3e3b409c2f4f6f60599e230"
  fn: "getOwners()(address[])"
  is: ["0x15aa4c1672a9f4fce50f0c47169daba74cd05055", "0xbececc0d46b3f06b0096c6b2bbc6e429fe7bd911", "0xbfec96b98adfa13051fd5b0b355237d63ec66c0a", "0xb8ead13c2d5625ae92d8bd67e723cc8770fd4dcd", "0x92cc30890c2860898442cbafc64922c7a9c6389b", "0x30d55af201d0981d916ffd57686a7945d5677024", "0x4565d8d0bdd3e24d04bfe0f3ea51460d1ef72de0"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x15aa4c1672a9f4fce50f0c47169daba74cd05055"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xbececc0d46b3f06b0096c6b2bbc6e429fe7bd911"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xbfec96b98adfa13051fd5b0b355237d63ec66c0a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xb8ead13c2d5625ae92d8bd67e723cc8770fd4dcd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x92cc30890c2860898442cbafc64922c7a9c6389b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x30d55af201d0981d916ffd57686a7945d5677024"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x4565d8d0bdd3e24d04bfe0f3ea51460d1ef72de0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x3da767e41e159a96a3e3b409c2f4f6f60599e230"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x3da767e41e159a96a3e3b409c2f4f6f60599e230"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x3da767e41e159a96a3e3b409c2f4f6f60599e230"
  fn: "nonce()(uint256)"
  is: 10
  says: "the Safe has run 10 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x3da767e41e159a96a3e3b409c2f4f6f60599e230"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x3da767e41e159a96a3e3b409c2f4f6f60599e230"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3da767e41e159a96a3e3b409c2f4f6f60599e230"]
  is: 2160155001040
  says: "the Safe holds 2,160,155 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0x3da767e41e159a96a3e3b409c2f4f6f60599e230"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001f6f34580d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3cce1c46048e894b4fc95f346b8a6a4239ec900714e5dcfc4ee13c05a4ef59d6a014f665073feb09022a672eb1d7d103702bb12577dcf6acd21725231b5054a9d1c0f6f3bc143246d50c201af8b30dc948fd058bed5ab7dc5b97e39a68452f729d376421d6462ad251eaa7f299e9841bc6ffeed0ea2884e136b301bf866342a38541cab4025f58a5b594d40d84f2cc73a8e69b1e59f4e1f5e76c880e0d20f43161d6161da8d3fd521da78df9a22035d82afa0d9710a26ae4c38f816edbd9a7b3f8a451b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3da767e41e159a96a3e3b409c2f4f6f60599e230":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x3da767e41e159a96a3e3b409c2f4f6f60599e230"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001f6f34580d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3cce1c46048e894b4fc95f346b8a6a4239ec900714e5dcfc4ee13c05a4ef59d6a014f665073feb09022a672eb1d7d103702bb12577dcf6acd21725231b5054a9d1c0f6f3bc143246d50c201af8b30dc948fd058bed5ab7dc5b97e39a68452f729d376421d6462ad251eaa7f299e9841bc6ffeed0ea2884e136b301bf866342a38541cab4025f58a5b594d40d84f2cc73a8e69b1e59f4e1f5e76c880e0d20f43161d6161da8d3fd521da78df9a22035d82afa0d9710a26ae4c38f816edbd9a7b3f8a451b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x3da767e41e159a96a3e3b409c2f4f6f60599e230"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001f6f34580d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3cce1c46048e894b4fc95f346b8a6a4239ec900714e5dcfc4ee13c05a4ef59d6a014f665073feb09022a672eb1d7d103702bb12577dcf6acd21725231b5054a9d1c0f6f3bc143246d50c201af8b30dc948fd058bed5ab7dc5b97e39a68452f729d376421d6462ad251eaa7f299e9841bc6ffeed0ea2884e136b301bf866342a38541cab4025f58a5b594d40d84f2cc73a8e69b1e59f4e1f5e76c880e0d20f43161d6161da8d3fd521da78df9a22035d82afa0d9710a26ae4c38f816edbd9a7b3f8a451b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3da767e41e159a96a3e3b409c2f4f6f60599e230":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x3da767e41e159a96a3e3b409c2f4f6f60599e230"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000015aa4c1672a9f4fce50f0c47169daba74cd05055000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x3da767e41e159a96a3e3b409c2f4f6f60599e230"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x3da767e41e159a96a3e3b409c2f4f6f60599e230"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000015aa4c1672a9f4fce50f0c47169daba74cd05055000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/13a508fbf370aab10b09fcafacc07dee84b05687/safe-cards/whose/group-6.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that three of its seven owners sign. All seven owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 2,160,155 USDT.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x3da767e41e159a96a3e3b409c2f4f6f60599e230#readProxyContract) needs three of its seven owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x3da767e41e159a96a3e3b409c2f4f6f60599e230) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x3da767e41e159a96a3e3b409c2f4f6f60599e230: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 1 priced token = $2,158,016
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: USDT $2.16M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0xcedca818 ($2.8M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
