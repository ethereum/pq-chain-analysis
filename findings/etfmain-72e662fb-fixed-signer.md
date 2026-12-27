---
id: etfmain-72e662fb-fixed-signer
format: 2
title: Investors' claims stop if the fixed claim key's account takes real code
status: confirmed
severity: CRITICAL
justification: Investors send the fixed claim key's signature; only that key's own account can vouch, and nothing replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x72e662fb393dcb9c6d96b6d63d13eb84370fd583'
  name: ETFmain
  code: verified
  code_url: https://etherscan.io/address/0x72e662fb393dcb9c6d96b6d63d13eb84370fd583#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc47b3410c1203b8f6701642bb84ae8cd1c78d82d'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Keep the claim key's account free of real code while claims are open, or deploy a new contract with a
  replaceable claim key.
evidence_level: source
checks:
- id: recover
  source: '0x72e662fb393dcb9c6d96b6d63d13eb84370fd583'
  file: ETFmain.sol
  line: 184
  has: require(recover(hash, signature) == generateCheck(hash));
  says: claim requires the recovered signer to equal generateCheck's address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: const
  source: '0x72e662fb393dcb9c6d96b6d63d13eb84370fd583'
  file: ETFmain.sol
  lines:
  - 168
  - 179
  has: return address(a);
  says: generateCheck returns the constant a, which the loop never changes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: const-bytes
  bytecode: '0x72e662fb393dcb9c6d96b6d63d13eb84370fd583'
  has: 72099ab840377529a4ea337414b1600a207f1388
  says: the runtime code pushes the fixed signer constant
  for:
  - notes
- id: ecrec
  source: '0x72e662fb393dcb9c6d96b6d63d13eb84370fd583'
  file: ETFmain.sol
  line: 160
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - notes
- id: allgas
  bytecode: '0x72e662fb393dcb9c6d96b6d63d13eb84370fd583'
  has: 90855afa158015
  says: 'the precompile call is GAS followed by STATICCALL: all remaining gas is forwarded'
  for:
  - notes
- id: claimpay
  source: '0x72e662fb393dcb9c6d96b6d63d13eb84370fd583'
  file: ETFmain.sol
  lines:
  - 186
  - 191
  has: TransferHelper.safeTransferETH(msg.sender, amount);
  says: claim pays the caller ETH from the contract's balance
  for:
  - what
  - whose
  - justification
- id: caller-signed
  source: '0x72e662fb393dcb9c6d96b6d63d13eb84370fd583'
  file: ETFmain.sol
  line: 183
  has: require(keccak256(abi.encodePacked(prefix, msg.sender, claim2amount))==hash);
  says: the signed message names the caller, so each investor sends the claim key's signature in their own transaction
  for:
  - what
  - justification
  - action
- id: invest
  source: '0x72e662fb393dcb9c6d96b6d63d13eb84370fd583'
  file: ETFmain.sol
  lines:
  - 230
  - 253
  has: function invest() public payable{
  says: anyone invests ETH; part is forwarded, the rest stays in the contract
  for:
  - what
  - whose
- id: setters
  source: '0x72e662fb393dcb9c6d96b6d63d13eb84370fd583'
  file: ETFmain.sol
  lines:
  - 209
  - 218
  has: function altParameter(address cover, address loft, address top, address etf, address robot) public onlyOwner{
  says: the owner's setters change pools, token, robot and funders, not the signer
  for:
  - action
  - evidence-1
  - justification
- id: signer-code
  code: '0x00099ab840377529a4ea337414b1600a207f1388'
  is: empty
  says: the fixed signer has no code at the block
  for:
  - action
- id: signer-nonce
  nonce: '0x00099ab840377529a4ea337414b1600a207f1388'
  is: 0
  says: the fixed signer has never sent a transaction
  for:
  - notes
- id: owner-nonce
  nonce: '0xc47b3410c1203b8f6701642bb84ae8cd1c78d82d'
  is: 33
  says: the owner key has sent transactions
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x72e662fb393dcb9c6d96b6d63d13eb84370fd583'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - what
- id: mint
  call: '0x9e101c3a19e38a02b3c2fcf0d2be4ce62c846488'
  data: '0xd0246f3300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x72e662fb393dcb9c6d96b6d63d13eb84370fd583'
  is: 0x
  says: the token still accepts mintByETF from this contract, so invest can run
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-72e662fb, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified ETFmain: claim pays only when the recovered signer (all gas) equals 0x00099ab8...1388,
    returned by a function whose loop never runs, so fixed; no setter. Dormant (0 ETH) but invest is public and
    reopens it. Re-rated MEDIUM to INFORMATIONAL, PQ-17 (a migration notice); a claim signature is checked in the
    same call that pays it, so not PQ-15. Refuter agreed; no correction by the reader. Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified ETFmain: claim pays only when the recovered signer (all gas) equals 0x00099ab8...1388, returned by a function whose loop never runs, so fixed; no setter. Dormant (0 ETH) but invest is pu..."
  claims: "c7f4ceb6a67b61e7b1ffa0926ae82279c9d9903022288164337b405eb0f00f2a"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (ETFmain.sol:181-192) pays the caller only if recover equals generateCheck's constant (loop never runs: k&s > 0x4E9B), no setter (209-218): investors lose, not the signer"
  claims: "729f6c0ba6d1918df954e166d794c113271c6a156eab9dcfd4df1cf795df543b"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 14 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "6f881873165bc715dd8f9fd5d2ac222f37f6675abc9f295a77bc58f0a39cc089"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 14 checks and header facts re-ran ok, no other card covers this issue; the owner's setters do not change the signer and there is no owner withdrawal: CRITICAL by R3/R4."
  claims: "6f881873165bc715dd8f9fd5d2ac222f37f6675abc9f295a77bc58f0a39cc089"
related: []
---

## What happens

Investors send ETH here and claim it back in their own transactions with a signature from a key fixed in the code; no function replaces that key. If its account takes real code, claims fail: a warm signer does not help, and only that key's own account can vouch, not the investor's.

## Evidence

- [claim](https://etherscan.io/address/0x72e662fb393dcb9c6d96b6d63d13eb84370fd583#code) pays only if the recovered signer equals an address fixed in the code; no function changes that address.

## Reviewer notes

### Mechanism

claim (lines 181-192) requires the hash to be the signed-message hash of the caller and the claimed total, then requires recover(hash, signature) to equal generateCheck(hash). recover (lines 146-164) calls the ecrecover precompile. generateCheck (lines 168-179) returns address(a), where a is the constant 0x099ab840377529a4ea337414b1600a207f1388; the loop never changes a, so the trusted signer is always 0x00099ab840377529a4ea337414b1600a207f1388. On a match, claim pays the difference to the caller, capped at the balance. invest (lines 230-253) is public and payable: it mints EtherFree tokens, forwards 10% of the amount to pools and funders, and leaves the rest here for claims. The owner (live, nonce 33) can change pools, token, robot and funders only (lines 209-218); none of these sets the signer and there is no withdrawal by the owner. The signer address has no code and has never sent a transaction, so its holder is not known from the chain. The contract holds 0 ETH at the block, so the claim path pays nothing now; any investor reopens it, and the token still accepts mintByETF from this contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: claim has none (lines 181-192).
- Ruled out: a setter for the signer: altParameter, altFunders and transferOwnership change pools, token, robot, funders and owner only (lines 109-113, 209-218).
- Ruled out: a fixed gas amount on the recovery: the only STATICCALL in the runtime code is preceded by GAS, so the precompile gets all remaining gas; no fixed-gas-recovery issue applies to this path.
- Ruled out: a rated rechecked-signature finding: a claim signature is checked in the same call that pays it, and the holder can redeem it at once; nothing is acted on that the signer could void later by migrating.
- Ruled out: the signer already having real code: it has no code and nonce 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: #3445: kept with unfixed: third-party: investors send the fixed claim key's signature, and only that key's own account could vouch.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
