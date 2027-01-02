---
id: safe-e928099f-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-2 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xe928099fc939af47f8658b4bc50d961364d29c1d"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe928099fc939af47f8658b4bc50d961364d29c1d#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 23101978
  whose: mixed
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
  call: "0xe928099fc939af47f8658b4bc50d961364d29c1d"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xe928099fc939af47f8658b4bc50d961364d29c1d"
  fn: "getOwners()(address[])"
  is: ["0xa7218a037f3713c0ce03a1caa3c471a95880e608", "0x87ea9ed0568f8d7bd2471550cdc75e856b2ccbfd"]
  says: "the two owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xa7218a037f3713c0ce03a1caa3c471a95880e608"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x87ea9ed0568f8d7bd2471550cdc75e856b2ccbfd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xe928099fc939af47f8658b4bc50d961364d29c1d"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xe928099fc939af47f8658b4bc50d961364d29c1d"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xe928099fc939af47f8658b4bc50d961364d29c1d"
  fn: "nonce()(uint256)"
  is: 26
  says: "the Safe has run 26 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xe928099fc939af47f8658b4bc50d961364d29c1d"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xe928099fc939af47f8658b4bc50d961364d29c1d"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe928099fc939af47f8658b4bc50d961364d29c1d"]
  is: 10957641687742022087841966
  says: "the Safe holds 10,957,642 senRLUSDv2"
  for: [what, evidence-3]
- id: holds-senpyusd
  call: "0xb576765fb15505433af24fee2c0325895c559fb2"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe928099fc939af47f8658b4bc50d961364d29c1d"]
  is: 4490917243055139959167416
  says: "and 4,490,917 senPYUSDV2"
  for: [what, notes]
- id: worth-senpyusd
  call: "0xb576765fb15505433af24fee2c0325895c559fb2"
  fn: "convertToAssets(uint256)(uint256)"
  args: [4490917243055139959167416]
  is: 9132478156652
  says: "which the vault counts as 9,132,478 PYUSD"
  for: [notes]
- id: holds-wsteth
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe928099fc939af47f8658b4bc50d961364d29c1d"]
  is: 1461055168585638887133
  says: "and 1,461 wstETH"
  for: [what, notes]
- id: taken
  call: "0xe928099fc939af47f8658b4bc50d961364d29c1d"
  data: "0x6a7612020000000000000000000000006dc58a0fdfc8d694e571dc59b9a52eeea780e6bf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000009105ef2376f89532b98ae0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000829297add7c33cd4832b9eced7a44e7f624cc8204dc747909586a3615ac0adeac626be5a37bad61e892160b25e4d9e875f23e742492c53dff77764d3e65fa1bb341b8136a98a7786276bb13e8a0ad2ac2394b94ea832d3eaa201207abdecca05612c6893aa1c2893254443e05c776e74df05585b2bac7d83886efd186abd56d0b5061c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe928099fc939af47f8658b4bc50d961364d29c1d":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the senRLUSDv2 to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xe928099fc939af47f8658b4bc50d961364d29c1d"
  data: "0x6a7612020000000000000000000000006dc58a0fdfc8d694e571dc59b9a52eeea780e6bf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000009105ef2376f89532b98ae0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000829297add7c33cd4832b9eced7a44e7f624cc8204dc747909586a3615ac0adeac626be5a37bad61e892160b25e4d9e875f23e742492c53dff77764d3e65fa1bb341b8136a98a7786276bb13e8a0ad2ac2394b94ea832d3eaa201207abdecca05612c6893aa1c2893254443e05c776e74df05585b2bac7d83886efd186abd56d0b5061c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xe928099fc939af47f8658b4bc50d961364d29c1d"
  data: "0x6a7612020000000000000000000000006dc58a0fdfc8d694e571dc59b9a52eeea780e6bf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000009105ef2376f89532b98ae0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000829297add7c33cd4832b9eced7a44e7f624cc8204dc747909586a3615ac0adeac626be5a37bad61e892160b25e4d9e875f23e742492c53dff77764d3e65fa1bb341b8136a98a7786276bb13e8a0ad2ac2394b94ea832d3eaa201207abdecca05612c6893aa1c2893254443e05c776e74df05585b2bac7d83886efd186abd56d0b5061c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe928099fc939af47f8658b4bc50d961364d29c1d":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xe928099fc939af47f8658b4bc50d961364d29c1d"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a7218a037f3713c0ce03a1caa3c471a95880e608000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xe928099fc939af47f8658b4bc50d961364d29c1d"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xe928099fc939af47f8658b4bc50d961364d29c1d"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a7218a037f3713c0ce03a1caa3c471a95880e608000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: paid-by-owner
  logs: "0xfa82580c16a31d0c1bc632a36f82e83efef3eec0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000a7218a037f3713c0ce03a1caa3c471a95880e608", "0x000000000000000000000000e928099fc939af47f8658b4bc50d961364d29c1d"]
  from: 23526021
  to: 23526021
  min: 1
  has: "0000000000000000000000000000000000000000000752a9ef080d43dd0ecc86"
  says: "owner 0xa7218a03 paid 8,852,850 aEthRLUSD into the Safe"
  for: [whose, notes]
- id: came-from-outside
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000048b5373313d36678753ec1b7446ee057af37ef66", "0x000000000000000000000000a7218a037f3713c0ce03a1caa3c471a95880e608"]
  from: 21775086
  to: 21775086
  min: 1
  has: "000000000000000000000000000000000000000000000000000001d1a94a2000"
  says: "0x48b53733 paid owner 0xa7218a03 2,000,000 USDC"
  for: [whose, notes]
- id: passed-on
  logs: "0xbeef01735c132ada46aa9aa4c54623caa92a64cb"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000a7218a037f3713c0ce03a1caa3c471a95880e608", "0x000000000000000000000000e928099fc939af47f8658b4bc50d961364d29c1d"]
  from: 21775113
  to: 21775113
  min: 1
  has: "000000000000000000000000000000000000000000018b0394d2d50dca7e5c4b"
  says: "27 blocks later the owner paid 1,865,401 steakUSDC into the Safe"
  for: [whose, notes]
- id: held-today
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/98167a8c6cc62f9a84cdd898d841d091996e0f12/safe-owner-payments/held-today/through-owners/shares.tsv"
  says: "the owners' share of what this Safe holds now: 100%, 100% and 62.6%"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c2d6-4cac-74ca-a8a6-c5a00e618e71, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and header fact re-reads; two ECDSA owners, no module or guard; owners can swap in contract signers, so MEDIUM; whose operator per the owners' own payments."
  claims: "070904e892eb1c6b1491b29cb65be1458eac4937c896c814393a8d7a1e06bf33"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owners, threshold 2, legacy check, holdings and both pass-through checks hold; 0x48b53733 (an account paying 195+ recipients) paid the owner $9.4M, so part is untied and mixed stands."
  claims: "48920054f468c8c6125826527cb7970b267eb5f44fc2be8e3fede0b55e9dbe98"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Sentence matches through-owners/shares.tsv (1.0/1.0/0.6259; 0.6226/0.6216/0.6226 if taken-out money returns first); 37.8% untied in that reading, so mixed holds; new holdings re-read."
  claims: "52030890cf97f1ec7a9b25910f724aa5ed648846473d58ed2f7fa71c1f1513d5"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify.py --value gives $23,101,978 (was $2,800,191), equal to the file: $20,301,787 net deposits; only value, its words and a History line changed; the action's selector fits the singleton."
  claims: "36575171aa1a07509109abd59c42e2743e21e6789e60f242c19082911c87e456"
related: []
---

## What happens

This Safe runs any transaction that both its owners sign. Both are ECDSA keys. A quantum attacker who derives both can take all it holds, above all 10,957,642 senRLUSDv2, 4,490,917 senPYUSDV2 and 1,461 wstETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xe928099fc939af47f8658b4bc50d961364d29c1d#readProxyContract) needs both its owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [senRLUSDv2](https://etherscan.io/address/0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf?a=0xe928099fc939af47f8658b4bc50d961364d29c1d) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 2 priced tokens = $23,101,978, of it $20,301,787 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- The simulation writes test keys into the owner list and changes nothing else.
- Lender and pool positions, read at block 26,738,500 by read-only calls (#6709): no supply or debt on the 14 Aave v4 Spokes of its four hubs, Aave v2 or v3, Spark, Compound v3 USDC or WETH, Liquity v1 or Maker, and no Liquity v2, Fluid or Uniswap v3 or v4 position NFT. Its own 18 transactions name it in events of the Steakhouse ETH vault, Euler's vault connector and three Euler vaults, two Aave tokens and Merkl's distributor: it holds no Steakhouse or Euler shares and has no Euler loan.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. The owners' accounts paid in $66.8M and took out $44.0M. $11.0M of what they paid in had come to an owner within a week before from 0x48b53733, which gave no owner most of its ETH apart from that money, so nothing shows whose that part is (checks came-from-outside, passed-on). No other account paid in. Of what it holds now, 100%, 100% and 62.6% is the owners', by three accountings: in proportion, newest money first, and owners' withdrawals from their own part (held-today). If money an owner had taken out counts as coming back first, it is 62.2% to 62.3% in all three. So part is the owners' own (check paid-by-owner) and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: `whose` changed from open to operator: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: `whose` from operator to mixed: part of what an owner paid in was others' money passing through (#6921).
- 2027-01-01: the owners' share of today's holdings added, by the census's rulings on #6921; `mixed` stands. The front names its senPYUSDV2 and wstETH too.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
