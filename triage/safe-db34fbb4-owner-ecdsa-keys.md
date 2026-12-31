---
id: safe-db34fbb4-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of this 2-of-2 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xdb34fbb4e7989c3f8957e9e9b346bf46ee0f0408"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdb34fbb4e7989c3f8957e9e9b346bf46ee0f0408#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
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
  call: "0xdb34fbb4e7989c3f8957e9e9b346bf46ee0f0408"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xdb34fbb4e7989c3f8957e9e9b346bf46ee0f0408"
  fn: "getOwners()(address[])"
  is: ["0x66a69f42d3ff7e49448e2a29e9ba76e677a9652b", "0x3ac64dff38bb89ef985cd2cf6efd619389bb0b38"]
  says: "the two owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x66a69f42d3ff7e49448e2a29e9ba76e677a9652b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x3ac64dff38bb89ef985cd2cf6efd619389bb0b38"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xdb34fbb4e7989c3f8957e9e9b346bf46ee0f0408"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xdb34fbb4e7989c3f8957e9e9b346bf46ee0f0408"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xdb34fbb4e7989c3f8957e9e9b346bf46ee0f0408"
  fn: "nonce()(uint256)"
  is: 351
  says: "the Safe has run 351 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xdb34fbb4e7989c3f8957e9e9b346bf46ee0f0408"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xdb34fbb4e7989c3f8957e9e9b346bf46ee0f0408"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdb34fbb4e7989c3f8957e9e9b346bf46ee0f0408"]
  is: 9281583415855804554110
  says: "the Safe holds 9,282 aEthWETH"
  for: [what, evidence-3]
- id: taken
  call: "0xdb34fbb4e7989c3f8957e9e9b346bf46ee0f0408"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000fb93ec2e6464f9cdbf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000825c9c38ee5645fb0c8c4c86f9fe96c21a54e99069aea8c965e48b0a1eacb237ab277b22403c707935c7b9f38765d3e73bb222236e2811e4600814a4d1bf0c7d641bb0324e8ae635d81120aa79f2ede51bdb8ade14434d0312657d9c29aebc6eef253a941ad01ffb2fc461a0516b09ae08c759ad80465e924b3c5e79ed092fb8b55e1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdb34fbb4e7989c3f8957e9e9b346bf46ee0f0408":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 4,641 of the aEthWETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xdb34fbb4e7989c3f8957e9e9b346bf46ee0f0408"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000fb93ec2e6464f9cdbf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000825c9c38ee5645fb0c8c4c86f9fe96c21a54e99069aea8c965e48b0a1eacb237ab277b22403c707935c7b9f38765d3e73bb222236e2811e4600814a4d1bf0c7d641bb0324e8ae635d81120aa79f2ede51bdb8ade14434d0312657d9c29aebc6eef253a941ad01ffb2fc461a0516b09ae08c759ad80465e924b3c5e79ed092fb8b55e1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xdb34fbb4e7989c3f8957e9e9b346bf46ee0f0408"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000fb93ec2e6464f9cdbf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000825c9c38ee5645fb0c8c4c86f9fe96c21a54e99069aea8c965e48b0a1eacb237ab277b22403c707935c7b9f38765d3e73bb222236e2811e4600814a4d1bf0c7d641bb0324e8ae635d81120aa79f2ede51bdb8ade14434d0312657d9c29aebc6eef253a941ad01ffb2fc461a0516b09ae08c759ad80465e924b3c5e79ed092fb8b55e1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdb34fbb4e7989c3f8957e9e9b346bf46ee0f0408":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xdb34fbb4e7989c3f8957e9e9b346bf46ee0f0408"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000066a69f42d3ff7e49448e2a29e9ba76e677a9652b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xdb34fbb4e7989c3f8957e9e9b346bf46ee0f0408"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xdb34fbb4e7989c3f8957e9e9b346bf46ee0f0408"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000066a69f42d3ff7e49448e2a29e9ba76e677a9652b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xdb34fbb4e7989c3f8957e9e9b346bf46ee0f0408"]
  is: [2452413210756772, 984702863255437, 981151566487191, 8316, 8016, 2071131877699124722]
  says: "Aave counts $24.5M of this Safe's deposits and $9.8M of its debt"
  for: [what, justification, notes]
- id: holds-2
  call: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdb34fbb4e7989c3f8957e9e9b346bf46ee0f0408"]
  is: 5352617746502053650807
  says: "the Safe holds 5,353 aEthwstETH"
  for: [what, notes]
- id: taken-2
  call: "0xdb34fbb4e7989c3f8957e9e9b346bf46ee0f0408"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c0000000000000000000000000000000000000000000001222a7e490f32c5e177000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c6527b61f064a0672f509973c02ce9c5b9a371f6eea80df492ff4d3a212fd8c62551e1b50a1055a66ecec166eb90a25c89976119d8e2863d8662c64b862fa5b81c9d39176ff73e4e8a55d67aa827b39205db5a332d4ba190578164bf7ab67afccf7fb3088b01ed58fe254285ce6dc6ad684e802d11b77953c218f52fe64fdff1991c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdb34fbb4e7989c3f8957e9e9b346bf46ee0f0408":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 5,353 aEthwstETH to a stranger"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the Safe's owners and threshold, each owner a plain key, no module and no guard, the forged-owner run and the debt against the deposits, all re-read; whose: mixed, read from the recount on #6709: other accounts paid in and nothing shows whose that is, and nothing on the card or on chain contradicts it; MEDIUM: the owners can swap in post-quantum contract owners"
  claims: "1863c202b2de4e9316e0edf515c367aa6b51c7703f1fae16af37a8dd8da20b61"
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at block 26,738,500: Safe 1.4.1 proxy, 2-of-2 plain ECDSA owners, no modules or guard, 9,282 aEthWETH and 5,353 aEthwstETH held, $9.8M Aave debt; test keys move them."
  claims: "5980ace221c3347dc43d5bb116517ea320c328bc15057eab3dfb406308bb5aa6"
related: []
---

## What happens

This Safe runs any transaction that both its owners sign. Both are ECDSA keys. A quantum attacker who derives both can take what it holds, above all 9,282 aEthWETH and 5,353 aEthwstETH, less the $9.8M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xdb34fbb4e7989c3f8957e9e9b346bf46ee0f0408#readProxyContract) needs both its owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send 4,641 [aEthWETH](https://etherscan.io/address/0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8?a=0xdb34fbb4e7989c3f8957e9e9b346bf46ee0f0408) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0xdb34fbb4e7989c3f8957e9e9b346bf46ee0f0408: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 5 priced tokens = $0
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 9,282 aEthWETH ($14.2M), 5,353 aEthwstETH ($10.3M). It owes $9.8M to Aave. `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- Aave counts $24.5M of deposits against $9.8M of debt, so $14.7M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. The owners' accounts paid in $61k, under 1% of what came in, and took out $3k. 0xa9ff08af left $6.6M. It had sent an owner 0.02 ETH, a small part of what that owner ran the Safe with. Other accounts left $14.9M, the largest 0xbea9f7fd with $4.6M. Nothing shows whose the rest is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: `whose` changed from open to mixed: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: back to a candidate with whose empty (mixed before): the payer isn't tied to an owner by the census's ruling on #6753 (#6921).
- 2026-12-31: #6656: confirmed by a second reader (not the finder): owners, threshold, modules and the forged-owner run re-read; whose read from the recount on #6709, nothing against it; MEDIUM stands.
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
