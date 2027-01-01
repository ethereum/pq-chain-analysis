---
id: gnosissafe-dac09f37-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-6 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xdac09f37e132d91b962f30e6ec40d2d08b82b0fa"
  name: "GnosisSafe"
  project: thales
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdac09f37e132d91b962f30e6ec40d2d08b82b0fa#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2415013
  whose: operator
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
  call: "0xdac09f37e132d91b962f30e6ec40d2d08b82b0fa"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xdac09f37e132d91b962f30e6ec40d2d08b82b0fa"
  fn: "getOwners()(address[])"
  is: ["0xef9705d917705f2c7ae734a1f77b2522134e4484", "0x57c4769fb677a04ba28a57246242623c98b7dab6", "0x0d858351a5fb419c9a3760647900d2f7ad526c83", "0xf55890702ad081a7f7066e2ea9a9d9385425bdf0", "0x10e7449c75dbbe2d18e9f4cceec7ab6c7d1f8a30", "0x1777c6d588fd931751762836811529c0073d6376"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xef9705d917705f2c7ae734a1f77b2522134e4484"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x57c4769fb677a04ba28a57246242623c98b7dab6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x0d858351a5fb419c9a3760647900d2f7ad526c83"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xf55890702ad081a7f7066e2ea9a9d9385425bdf0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x10e7449c75dbbe2d18e9f4cceec7ab6c7d1f8a30"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x1777c6d588fd931751762836811529c0073d6376"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xdac09f37e132d91b962f30e6ec40d2d08b82b0fa"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xdac09f37e132d91b962f30e6ec40d2d08b82b0fa"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xdac09f37e132d91b962f30e6ec40d2d08b82b0fa"
  fn: "nonce()(uint256)"
  is: 831
  says: "the Safe has run 831 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xdac09f37e132d91b962f30e6ec40d2d08b82b0fa"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xdac09f37e132d91b962f30e6ec40d2d08b82b0fa"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdac09f37e132d91b962f30e6ec40d2d08b82b0fa"]
  is: 1308598385359
  says: "the Safe holds 1,308,598 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0xdac09f37e132d91b962f30e6ec40d2d08b82b0fa"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000130ae8abacf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3a3f4337bdae4151815f19a7036eab6598ce08fc0247de1d257dae0d91dd50ab32cbd0bf3a7921931749da65aa841c73dfe858c22ec155d6b3dbdc2d79077dc1b1b41b396c065712b49192a639bd5572b841ba19df7caff7cd33bacc6b148d6835b0b648203cbdb6b230b48a1d42f9635d893e002cf6ce8f02ff91a1501bbf7860f1c32274335b8ea951f4a3975099c8d43c0352330764babe75de00c070b577c67114f63a050c26878a55474dd954405f8a76d95739fafbd53a49bc613df5e79f44f1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdac09f37e132d91b962f30e6ec40d2d08b82b0fa":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xdac09f37e132d91b962f30e6ec40d2d08b82b0fa"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000130ae8abacf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3a3f4337bdae4151815f19a7036eab6598ce08fc0247de1d257dae0d91dd50ab32cbd0bf3a7921931749da65aa841c73dfe858c22ec155d6b3dbdc2d79077dc1b1b41b396c065712b49192a639bd5572b841ba19df7caff7cd33bacc6b148d6835b0b648203cbdb6b230b48a1d42f9635d893e002cf6ce8f02ff91a1501bbf7860f1c32274335b8ea951f4a3975099c8d43c0352330764babe75de00c070b577c67114f63a050c26878a55474dd954405f8a76d95739fafbd53a49bc613df5e79f44f1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xdac09f37e132d91b962f30e6ec40d2d08b82b0fa"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000130ae8abacf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3a3f4337bdae4151815f19a7036eab6598ce08fc0247de1d257dae0d91dd50ab32cbd0bf3a7921931749da65aa841c73dfe858c22ec155d6b3dbdc2d79077dc1b1b41b396c065712b49192a639bd5572b841ba19df7caff7cd33bacc6b148d6835b0b648203cbdb6b230b48a1d42f9635d893e002cf6ce8f02ff91a1501bbf7860f1c32274335b8ea951f4a3975099c8d43c0352330764babe75de00c070b577c67114f63a050c26878a55474dd954405f8a76d95739fafbd53a49bc613df5e79f44f1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdac09f37e132d91b962f30e6ec40d2d08b82b0fa":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xdac09f37e132d91b962f30e6ec40d2d08b82b0fa"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ef9705d917705f2c7ae734a1f77b2522134e4484000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xdac09f37e132d91b962f30e6ec40d2d08b82b0fa"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xdac09f37e132d91b962f30e6ec40d2d08b82b0fa"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ef9705d917705f2c7ae734a1f77b2522134e4484000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/13a508fbf370aab10b09fcafacc07dee84b05687/safe-cards/whose/group-6.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
- id: named
  ref: "https://github.com/thales-markets/overtime-improvement-proposals/blob/12ddfa06823988d0fa92273884ac1e85fd7a9412/OIPs/TIP-222.md#L55"
  says: "a Thales DAO proposal names this Safe as its receiving wallet on Ethereum"
  for: [project, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d318-2b7d-7064-924d-028ea628b494, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 3-of-6 Safe with six plain ECDSA owners, no module or guard, ecrecover checks membership only, and three test keys move the USDC while the real owners refuse."
  claims: "c643ca69c754fdc28a0a92fb8eadbb337efed3cf3a8a8e6d2cc7856e6a8f1a07"
related: []
---

## What happens

This Safe runs any transaction that three of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 1,308,598 USDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xdac09f37e132d91b962f30e6ec40d2d08b82b0fa#readProxyContract) needs three of its six owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0xdac09f37e132d91b962f30e6ec40d2d08b82b0fa) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 170 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xdac09f37e132d91b962f30e6ec40d2d08b82b0fa: verified, name Proxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 250.70 ETH + 7 priced tokens = $2,415,013
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: USDC $1.31M, USDT $720k, ETH $386k. `value.usd` doesn't count THALES $7.66M, OVER $2.19M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). Two owners paid in $12.1M and took out $32.2M, 0x1777c6d5 the most. 0x461783a8 paid in $3k, and gave an owner most of its ETH before that owner ran the Safe. Ten former owners count as owners. Of what it holds today, 3 to 17% is the owners' by three ways of counting. The rest came from other accounts, the most from 0x8314125c ($16.5M), 0x4d03ef00 ($11.9M), 0x4da7493c ($9.8M); nothing shows whose it is. A proposal of the Thales DAO names this Safe as its receiving wallet on Ethereum (check named). So the money is read as the DAO's own.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
