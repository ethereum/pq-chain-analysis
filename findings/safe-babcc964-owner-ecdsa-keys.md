---
id: safe-babcc964-owner-ecdsa-keys
format: 2
title: "One forged owner key can take the money of this 1-of-1 Safe"
status: confirmed
severity: MEDIUM
justification: "One forged owner key moves what it holds; its owner can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xbabcc964619cf5c8a57f2b989a35cd887e8ce739"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbabcc964619cf5c8a57f2b989a35cd887e8ce739#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace the ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes32,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 147
  has: checkSignatures(msg.sender, txHash, signatures);
  says: execTransaction checks the owners' signatures over the transaction hash
  for: [what, justification]
- id: exec-call
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 180
  has: success = execute(to, value, data, operation,
  says: then it executes whatever call or delegatecall the owners signed
  for: [what, justification]
- id: ecdsa
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 336
  has: currentOwner = ecrecover(dataHash, uint8(v), r, s);
  says: an owner's signature is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ethsign
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 332
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: an eth_sign signature is recovered with ECDSA too
  for: [evidence-1, notes]
- id: isowner
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 338
  has: owners[currentOwner] == address(0)
  says: each recovered or named address must be an owner
  for: [what, evidence-1, justification]
- id: approve
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 328
  has: if (executor != currentOwner && approvedHashes[currentOwner][dataHash] == 0)
  says: an owner also counts if it sends the transaction or approved the hash on-chain
  for: [notes]
- id: erc1271
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 270
  has: ISignatureValidator(owner).isValidSignature(dataHash, contractSignature) != EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes32,bytes) with the full signature
  for: [action, justification, notes]
- id: magic
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 7
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x1626ba7e;
  says: the answer it wants is the final ERC-1271 magic value
  for: [action, notes]
- id: magic-code
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 631626ba7e
  says: the singleton's code holds the final ERC-1271 selector
  for: [action, notes]
- id: legacy-absent
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 20c13b0b
  absent: true
  says: the singleton's code does not hold the legacy isValidSignature(bytes,bytes) value
  for: [action, notes]
- id: swap
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  lines:
  - 90
  - 102
  has: owners[newOwner] = owners[oldOwner]; owners[prevOwner] = newOwner; owners[oldOwner] = address(0);
  says: swapOwner puts a new owner in place of an old one
  for: [action, justification]
- id: swap-auth
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  line: 90
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public override authorized
  says: swapOwner is authorized only
  for: [action]
- id: self
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/common/SelfAuthorized.sol
  line: 12
  has: if (msg.sender != address(this)) revertWithError("GS031");
  says: authorized functions run only when the Safe calls itself, that is through an owner-approved transaction
  for: [action, justification]
- id: threshold
  call: "0xbabcc964619cf5c8a57f2b989a35cd887e8ce739"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xbabcc964619cf5c8a57f2b989a35cd887e8ce739"
  fn: "getOwners()(address[])"
  is: ["0x916b7621ea6e2dea1f14f8b11e2df633ae4e983b"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x916b7621ea6e2dea1f14f8b11e2df633ae4e983b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xbabcc964619cf5c8a57f2b989a35cd887e8ce739"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0xbabcc964619cf5c8a57f2b989a35cd887e8ce739"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xbabcc964619cf5c8a57f2b989a35cd887e8ce739"
  fn: "nonce()(uint256)"
  is: 73
  says: "the Safe has run 73 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xbabcc964619cf5c8a57f2b989a35cd887e8ce739"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xbabcc964619cf5c8a57f2b989a35cd887e8ce739"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xbdfa7b7893081b35fb54027489e2bc7a38275129"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbabcc964619cf5c8a57f2b989a35cd887e8ce739"]
  is: 647026136568383076844
  says: "the Safe holds 647 aEthweETH"
  for: [what, evidence-3]
- id: taken
  call: "0xbabcc964619cf5c8a57f2b989a35cd887e8ce739"
  data: "0x6a761202000000000000000000000000bdfa7b7893081b35fb54027489e2bc7a382751290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000001189a54d8f0bed7cf6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041034d76e20688e9c5d7c5c31af523d34a006baddb2bd4cae5135b27889239b20615f9f4ed33765e79dad2faf8cf414f4b0cb60b82aaa09906e950171f75fc64361c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xbabcc964619cf5c8a57f2b989a35cd887e8ce739":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 324 of the aEthweETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xbabcc964619cf5c8a57f2b989a35cd887e8ce739"
  data: "0x6a761202000000000000000000000000bdfa7b7893081b35fb54027489e2bc7a382751290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000001189a54d8f0bed7cf6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041034d76e20688e9c5d7c5c31af523d34a006baddb2bd4cae5135b27889239b20615f9f4ed33765e79dad2faf8cf414f4b0cb60b82aaa09906e950171f75fc64361c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xbabcc964619cf5c8a57f2b989a35cd887e8ce739"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000916b7621ea6e2dea1f14f8b11e2df633ae4e983b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xbabcc964619cf5c8a57f2b989a35cd887e8ce739"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xbabcc964619cf5c8a57f2b989a35cd887e8ce739"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000916b7621ea6e2dea1f14f8b11e2df633ae4e983b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xbabcc964619cf5c8a57f2b989a35cd887e8ce739"]
  is: [110320573153002, 15019490320281, 71030556739060, 8100, 7800, 5949580335177431501]
  says: "Aave counts $1.1M of this Safe's deposits and $0.2M of its debt"
  for: [what, justification, notes]
- id: paid-by-owner
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000916b7621ea6e2dea1f14f8b11e2df633ae4e983b", "0x000000000000000000000000babcc964619cf5c8a57f2b989a35cd887e8ce739"]
  from: 25383986
  to: 25383986
  min: 1
  has: "000000000000000000000000000000000000000000000000000001001d1bf800"
  says: "the owner 0x916b7621 paid 1,100,000 USDC into the Safe"
  for: [whose, notes]
- id: paid-by-other
  logs: "0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000a9d1e08c7793af67e9d92fe308d5697fb81d3e43", "0x000000000000000000000000babcc964619cf5c8a57f2b989a35cd887e8ce739"]
  from: 25323223
  to: 25323223
  min: 1
  has: "000000000000000000000000000000000000000000003f86fb13bb08f7f5b000"
  says: "0xa9d1e08c, not an owner, paid 299,999 USD1 into the Safe"
  for: [whose, notes]
- id: came-back
  logs: "0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000003ca23fd5f0ca87d01f6ec6cd14a8ae60c2b97d", "0x000000000000000000000000babcc964619cf5c8a57f2b989a35cd887e8ce739"]
  from: 25532656
  to: 25532656
  min: 1
  has: "000000000000000000000000000000000000000000003f96c8c87231466c0317"
  says: "148,496 blocks after the Safe had sent it out, it got back 300,291 USD1"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c8e7-026d-729e-9161-e7b375f65507, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds at block 26,738,500: one forged owner key meets the 1-of-1 threshold, the owners can swap in signer contracts, and whose is operator from the corrected whole-life reading."
  claims: "b2e9d6e709c8f0ca43cf8697e5c782112bd89ebaba24423fbbee0f29d2065e7b"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Payments, run and refusal, owner, threshold, no module or guard and the Aave position hold; at cost the owner's share is about 78.6%, so mixed stands; value.usd 0 is the tool pricing only dust USD1."
  claims: "0a0b38cafd62c6b87d079ec6d6b80f804a8a12ed147174ebe4d0d1927ea986ce"
related: []
---

## What happens

This Safe runs any transaction that its one owner signs, and that owner is an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 647 aEthweETH, less the $0.2M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xbabcc964619cf5c8a57f2b989a35cd887e8ce739#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send 324 [aEthweETH](https://etherscan.io/address/0xbdfa7b7893081b35fb54027489e2bc7a38275129?a=0xbabcc964619cf5c8a57f2b989a35cd887e8ce739) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xff51a5898e281db6dfc7855790607438df2ca44b
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xbabcc964619cf5c8a57f2b989a35cd887e8ce739: verified, name SafeProxy
- Sourcify for 0xff51a5898e281db6dfc7855790607438df2ca44b: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $0
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $1,103,206 at the block, by those protocols' own prices, before the debt against them.
- Aave counts $1.1M of deposits against $0.2M of debt, so $1.0M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: Etherscan's full lists up to block 26,738,500, replayed in order, not re-run here beyond the checks. The owner paid in $1.4M and took out $401k (check paid-by-owner). 0xa9d1e08c paid in 299,999 USD1, and nothing shows whose that is (check paid-by-other). The Safe sent it to a contract, got 300,291 USD1 back 148,000 blocks later (check came-back) and bought weETH with it. Of what the Safe holds now, 78% is the owner's by all three accountings: in proportion, newest money first, and the owner's withdrawals taken from the owner's part. So `whose` is mixed.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` kept, amounts recounted: payers read again by full address, equal payments each counted (#6709).
- 2027-01-01: `whose` from operator to mixed: an outside payment is still part of what it holds (#6921).
