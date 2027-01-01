---
id: safe-daeada3d-owner-ecdsa-keys
format: 2
title: "Five forged owner keys can empty this 5-of-9 Safe"
status: confirmed
severity: MEDIUM
justification: "Five forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xdaeada3d210d2f45874724beea03c7d4bbd41674"
  name: "Safe"
  project: ribbon-finance
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdaeada3d210d2f45874724beea03c7d4bbd41674#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2824482
  whose: operator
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
  call: "0xdaeada3d210d2f45874724beea03c7d4bbd41674"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "five owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xdaeada3d210d2f45874724beea03c7d4bbd41674"
  fn: "getOwners()(address[])"
  is: ["0xa1ba7bc0371e6ee80177bb3baba8b8bfb3e10c61", "0x78450ae1da8b79add208471f53fe96d774faa274", "0xcbdb43db8fe65eb841693ba544444f7ebe06c517", "0xca695144ed80d2e5f10c8938c08dffbf2516a170", "0x881690382102106b00a99e3db86056d0fc71eee6", "0xa97b857a399b4ef95ee16b0748f4ff78d22284c8", "0xd54f7ab07175d9effc4b72581517800b47ee7094", "0x2ee4e5f61922c05d41983e827a84dfb2f3e742b0", "0x1a9db13d505c73f28f3ac75bd98ebf878fc91e9f"]
  says: "the nine owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xa1ba7bc0371e6ee80177bb3baba8b8bfb3e10c61"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x78450ae1da8b79add208471f53fe96d774faa274"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xcbdb43db8fe65eb841693ba544444f7ebe06c517"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xca695144ed80d2e5f10c8938c08dffbf2516a170"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x881690382102106b00a99e3db86056d0fc71eee6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xa97b857a399b4ef95ee16b0748f4ff78d22284c8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xd54f7ab07175d9effc4b72581517800b47ee7094"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x2ee4e5f61922c05d41983e827a84dfb2f3e742b0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0x1a9db13d505c73f28f3ac75bd98ebf878fc91e9f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xdaeada3d210d2f45874724beea03c7d4bbd41674"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xdaeada3d210d2f45874724beea03c7d4bbd41674"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xdaeada3d210d2f45874724beea03c7d4bbd41674"
  fn: "nonce()(uint256)"
  is: 232
  says: "the Safe has run 232 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xdaeada3d210d2f45874724beea03c7d4bbd41674"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xdaeada3d210d2f45874724beea03c7d4bbd41674"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdaeada3d210d2f45874724beea03c7d4bbd41674"]
  is: 790222945595475623258
  says: "the Safe holds 790 WETH"
  for: [what, evidence-3]
- id: taken
  call: "0xdaeada3d210d2f45874724beea03c7d4bbd41674"
  data: "0x6a761202000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000002ad68bde3d0d27fd5a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001457acd6998d8c2d396bed947de9635fbc18abc5b76ad13cd80e9081c1ebeb575b00420f0b0bc4e4967126a570ab8b14765360e1880babda5e4919d14d0124792f91b884fd5dab0bb36b9b0960858f92abac2f2e351fee90a2ef9fe7435ac93d94a25053129ff01c3219eabb3d72f8fbe41a8b7dd33c770200b7a2d9f4083f44c49101bca6d5f814099ed3c47a1fad26ea220d1b87d1510e3a2ec905da24abc40fd37a15cd541f581601bd621fa850e6eb4796d185f7248958cd2ee79df07908a06466d1b09bfdc472cbc872b79c1d8c4ae0c52c3cb9486d9d66a66b5f1a5d302ba5a68d204bf035746bea246672e681af5c2cf73ce455c021ebbb93dc851dd38d5d858181bc199c613be38f4562e73616d36accd3b553affc89a285ff4f995b3b1fb7840b14d1710b2aa847b24c1073cceb8218954e0e26ce5471be746db1ca55027a826401c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdaeada3d210d2f45874724beea03c7d4bbd41674":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with five test keys set as owners, their signatures send all of the WETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xdaeada3d210d2f45874724beea03c7d4bbd41674"
  data: "0x6a761202000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000002ad68bde3d0d27fd5a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001457acd6998d8c2d396bed947de9635fbc18abc5b76ad13cd80e9081c1ebeb575b00420f0b0bc4e4967126a570ab8b14765360e1880babda5e4919d14d0124792f91b884fd5dab0bb36b9b0960858f92abac2f2e351fee90a2ef9fe7435ac93d94a25053129ff01c3219eabb3d72f8fbe41a8b7dd33c770200b7a2d9f4083f44c49101bca6d5f814099ed3c47a1fad26ea220d1b87d1510e3a2ec905da24abc40fd37a15cd541f581601bd621fa850e6eb4796d185f7248958cd2ee79df07908a06466d1b09bfdc472cbc872b79c1d8c4ae0c52c3cb9486d9d66a66b5f1a5d302ba5a68d204bf035746bea246672e681af5c2cf73ce455c021ebbb93dc851dd38d5d858181bc199c613be38f4562e73616d36accd3b553affc89a285ff4f995b3b1fb7840b14d1710b2aa847b24c1073cceb8218954e0e26ce5471be746db1ca55027a826401c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xdaeada3d210d2f45874724beea03c7d4bbd41674"
  data: "0x6a761202000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000002ad68bde3d0d27fd5a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001457acd6998d8c2d396bed947de9635fbc18abc5b76ad13cd80e9081c1ebeb575b00420f0b0bc4e4967126a570ab8b14765360e1880babda5e4919d14d0124792f91b884fd5dab0bb36b9b0960858f92abac2f2e351fee90a2ef9fe7435ac93d94a25053129ff01c3219eabb3d72f8fbe41a8b7dd33c770200b7a2d9f4083f44c49101bca6d5f814099ed3c47a1fad26ea220d1b87d1510e3a2ec905da24abc40fd37a15cd541f581601bd621fa850e6eb4796d185f7248958cd2ee79df07908a06466d1b09bfdc472cbc872b79c1d8c4ae0c52c3cb9486d9d66a66b5f1a5d302ba5a68d204bf035746bea246672e681af5c2cf73ce455c021ebbb93dc851dd38d5d858181bc199c613be38f4562e73616d36accd3b553affc89a285ff4f995b3b1fb7840b14d1710b2aa847b24c1073cceb8218954e0e26ce5471be746db1ca55027a826401c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdaeada3d210d2f45874724beea03c7d4bbd41674":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xdaeada3d210d2f45874724beea03c7d4bbd41674"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a1ba7bc0371e6ee80177bb3baba8b8bfb3e10c61000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xdaeada3d210d2f45874724beea03c7d4bbd41674"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xdaeada3d210d2f45874724beea03c7d4bbd41674"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a1ba7bc0371e6ee80177bb3baba8b8bfb3e10c61000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/12eb63b50c413315df3859f93c50e025d6c28290/safe-cards/whose/group-5.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: named
  ref: "https://github.com/ribbon-finance/governance/blob/6f4e2a4bc6ad22046739d88ac712ccf143a08e64/params.js#L6"
  says: "Ribbon's own repository calls this Safe its DAO multisig"
  for: [project, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d2a9-d9f5-70a6-beeb-e66bd5454798, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A 5-of-9 Safe with nine plain ECDSA owners, no modules or guard; swapOwner and the simulation match the checks and the chain."
  claims: "f040c60a00a86dff8ac1db78697757fd057035666e354646c885de63a88bf47e"
related: []
---

## What happens

This Safe runs any transaction that five of its nine owners sign. All nine owners are ECDSA keys. A quantum attacker who derives five of them can take all it holds, above all 790 WETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xdaeada3d210d2f45874724beea03c7d4bbd41674#readProxyContract) needs five of its nine owners, none with code.
- In a simulation, five test keys in the owners' places make the Safe send all its [WETH](https://etherscan.io/address/0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2?a=0xdaeada3d210d2f45874724beea03c7d4bbd41674) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 5 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 170 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xdaeada3d210d2f45874724beea03c7d4bbd41674: verified, name Proxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 9.39 ETH + 9 priced tokens = $2,824,482
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: WETH $1.22M, USDC $755k, wstETH $701k, AAVE $50k, WBTC $38k, rETH $30k. `value.usd` doesn't count AEVO $2.30M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. Seven former owners count as owners. Of what it holds today, none is shown to be the owners'. The rest came from other accounts and its own token: the largest not the owners' are $14.7M minted to it (RBN), $5.8M from 0xd25077e9, $5.3M from 0x42c1357a, $3.0M from 0x0b7ffc1f (EasyAuction), $1.1M from 0x29ff0f59 and $1.1M from 0x28666c39. Ribbon's own repository calls this Safe its DAO multisig (check named). So the money is read as the DAO's own.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
