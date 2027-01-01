---
id: gnosissafe-0621728d-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x0621728df694a096a8fa5c7a3f5f0528df101a10"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0621728df694a096a8fa5c7a3f5f0528df101a10#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 21222
  whose:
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
  call: "0x0621728df694a096a8fa5c7a3f5f0528df101a10"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x0621728df694a096a8fa5c7a3f5f0528df101a10"
  fn: "getOwners()(address[])"
  is: ["0xd0ece2c3c594071fb680e438d6d81bc883068ac7", "0xf5fa1e9e7dc966018f92a4bd3bd411e87997f7f5", "0x8586bde8039d704010f0f6a86282cb0f78069669", "0xcbad577be6d55324b7e5387dd7a422613d046bfb"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xd0ece2c3c594071fb680e438d6d81bc883068ac7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xf5fa1e9e7dc966018f92a4bd3bd411e87997f7f5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x8586bde8039d704010f0f6a86282cb0f78069669"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xcbad577be6d55324b7e5387dd7a422613d046bfb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x0621728df694a096a8fa5c7a3f5f0528df101a10"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x0621728df694a096a8fa5c7a3f5f0528df101a10"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x0621728df694a096a8fa5c7a3f5f0528df101a10"
  fn: "nonce()(uint256)"
  is: 55
  says: "the Safe has run 55 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x0621728df694a096a8fa5c7a3f5f0528df101a10"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x0621728df694a096a8fa5c7a3f5f0528df101a10"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x8c106eedad96553e64287a5a6839c3cc78afa3d0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0621728df694a096a8fa5c7a3f5f0528df101a10"]
  is: 1431610305515273177759552
  says: "the Safe holds 1,431,610 gtusdcp"
  for: [what, evidence-3]
- id: taken
  call: "0x0621728df694a096a8fa5c7a3f5f0528df101a10"
  data: "0x6a7612020000000000000000000000008c106eedad96553e64287a5a6839c3cc78afa3d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000012f27c00b1da9ffdf7f400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000822aad0cefa1b0de061af34329a09941d2fe2ae9f4cb2e755d6424631bc1fc04a036e9cef00bfcdbe581b4c6d3a37ea26c593004b937823c48d66901fb3a4c1a811c3398e6e05fd0c142d21e771c991117bd84ca721a78b97c2961aaf94c4977ee0368e30cac20cb10b31657dca197350d4fc43ee535403d2d91ed2ffabcaa2086a81b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x0621728df694a096a8fa5c7a3f5f0528df101a10":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the gtusdcp to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x0621728df694a096a8fa5c7a3f5f0528df101a10"
  data: "0x6a7612020000000000000000000000008c106eedad96553e64287a5a6839c3cc78afa3d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000012f27c00b1da9ffdf7f400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000822aad0cefa1b0de061af34329a09941d2fe2ae9f4cb2e755d6424631bc1fc04a036e9cef00bfcdbe581b4c6d3a37ea26c593004b937823c48d66901fb3a4c1a811c3398e6e05fd0c142d21e771c991117bd84ca721a78b97c2961aaf94c4977ee0368e30cac20cb10b31657dca197350d4fc43ee535403d2d91ed2ffabcaa2086a81b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x0621728df694a096a8fa5c7a3f5f0528df101a10"
  data: "0x6a7612020000000000000000000000008c106eedad96553e64287a5a6839c3cc78afa3d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000012f27c00b1da9ffdf7f400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000822aad0cefa1b0de061af34329a09941d2fe2ae9f4cb2e755d6424631bc1fc04a036e9cef00bfcdbe581b4c6d3a37ea26c593004b937823c48d66901fb3a4c1a811c3398e6e05fd0c142d21e771c991117bd84ca721a78b97c2961aaf94c4977ee0368e30cac20cb10b31657dca197350d4fc43ee535403d2d91ed2ffabcaa2086a81b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x0621728df694a096a8fa5c7a3f5f0528df101a10":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x0621728df694a096a8fa5c7a3f5f0528df101a10"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d0ece2c3c594071fb680e438d6d81bc883068ac7000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x0621728df694a096a8fa5c7a3f5f0528df101a10"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x0621728df694a096a8fa5c7a3f5f0528df101a10"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d0ece2c3c594071fb680e438d6d81bc883068ac7000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: validators
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/validators/0621728d.tsv"
  says: "the Safe's 18 active validators at the block, with 576 ETH; the credentials name this Safe"
  for: [what, evidence-3, notes]
- id: beacon-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  says: "the chain names the same beacon block as the validators' record"
  for: [notes]
- id: exits-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/exits-all.txt"
  says: "two test keys order all 18 validators to exit, then send away the ETH and the stake; with one key fewer it is refused"
  for: [what, evidence-3, notes]
- id: exits-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/All.t.sol"
  says: "the test behind that output"
  for: [notes]
- id: exit-queue
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/README.md"
  says: "how long exits and merges wait, by the consensus spec and the exits scheduled at the block"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c9f8-16c3-73b2-89dd-15ecfb06dc61, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-4 Safe, four plain ECDSA owners; two test keys send all 1,431,610 gtusdcp, refused with real owners and with one key short; no modules, no guard; swapOwner is a Safe self-call, so the owners can swap in post-quantum signer contracts in place; mixed whose reading stated under Checks."
  claims: "678b19173c1fd2ab8c1e8c08ba56cec604c5352d73e4b4d21d84c1eb3983e675"
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 30 checks re-run ok: 2-of-4 plain-key Safe, 18 validators (576.14 ETH) with credentials to the Safe, exit run, 1,431,610 gtusdcp and no module or guard backed."
  claims: "bf3cb8a84fa4a66240049bf7b4f8810e40384ca2fb69d5d3606d657956d43617"
related: []
---

## What happens

This Safe runs any transaction that two of its four owners sign, all with ECDSA keys. A quantum attacker who derives two of them takes all it holds, above all 1,431,610 gtusdcp. It can also order the Safe's validators to exit, and their 576 ETH arrives three to five weeks later.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x0621728df694a096a8fa5c7a3f5f0528df101a10#readProxyContract) needs two of its four owners, none with code. On a fork, two test keys also order [all 18 validators](https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/exits-all.txt) to exit; [their withdrawals](https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/validators/0621728d.tsv) pay out to this Safe.
- In a simulation, two test keys in the owners' places make the Safe send all its [gtusdcp](https://etherscan.io/address/0x8c106eedad96553e64287a5a6839c3cc78afa3d0?a=0x0621728df694a096a8fa5c7a3f5f0528df101a10) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

The Safe is also the withdrawal address of 18 validators. A withdrawal address can order an exit without the validator's key (EIP-7002). The exits already scheduled fill about 20 days, then come a fixed delay of 1.1 days and up to about six days until the sweep pays it out. The wait is no defence: nothing in the spec undoes an accepted exit, and the attacker holds the Safe when the ETH arrives.

What the beacon chain does with the order follows from its spec and wasn't run.

### Checks

- `value.usd` doesn't count the 576.14 ETH in validators (census ruling on #209, 2026-12-31).
- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x0621728df694a096a8fa5c7a3f5f0528df101a10: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 13.84 ETH + 2 priced tokens = $21,222
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $1,499,208 at the block, by those protocols' own prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and every token with a DefiLlama price at the block. No owner paid in. 0xe516d46a, an owner before, paid in $520k and took out $520k, $267k of it in USDP. So the owners' side has nothing left. Other accounts left $5.0M, the largest 0x28c6c062 with $2.8M, and nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: `whose` changed from open to mixed: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: the validators' stake added (#6709).
- 2026-12-31: `whose` left open and the card back to a candidate: the first count had missed tokens the Safe paid back (USDP), and the owners' side has nothing left (#6921).
