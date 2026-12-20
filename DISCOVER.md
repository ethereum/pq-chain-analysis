# DISCOVER.md: open questions

The registry finds a kind of breakage only when someone asks the question that shows it. This file lists the
questions asked so far and those still open. The lead opens a `discover` task from an open line (SWARM.md, "A discover
task"); its result is `triage/` entries, or leads, or a zero that goes into LESSONS.md. Propose a new question on the
issue labeled `swarm:health`: one line, and why it could break or expose a contract.

## Not fixed by the amended EIP-8151 (first)

Since 2026-12-17 the swarm asks only these questions (SWARM.md, "Focus"): what activation day or a migration still
breaks when a warm signer or a vouch cannot help, because someone else loses, no signature is involved, or the
signer's code cannot run first (`AGENTS.md`, "Severity"). Contracts, and systems around contracts: the OP Stack's
fault proofs were found by asking who else reuses a recovery's answer. Each question starts with a scan, before any
single contract is read: of deployed bytecode, for the contracts; then of accounts, for who has something at stake in
them. A scan's flag says where to look, never what is true. The questions of the table further down, most of them
about exposure, wait until this list is exhausted (the owner: "The rest can come once we don't have any other
finding").

| Question | Scan | Status |
|---|---|---|
| Account logic that accepts only the account's own key (PQ-20): every delegate code a mainnet account points to, and the accounts on each | Accounts whose code is `0xef0100` and a delegate, grouped by delegate, with what they hold; then each delegate's code for a recovery compared with the address the code runs at and no other key | #3423 (every delegate at block 26,650,000, 2026-12-18): 128 candidates in #3497, each on the account that holds the most on its delegate (#3450), confirm tasks #3550 and #3551; the 434 open rows of `7702-own-key-only` are read in their lanes; 2026-12-19, the delegates a code classifier finds with no card or row: the 77 codes no card has, #3659; the 1,047 delegates that run a carded delegate's code at their own address, #3660 (each delegate address its own card, keyed by the designator); #3659 filed one (#3684) and left 73 ranked leads, #3693; #3777 found 18 PQ-20 entries filed on delegate logic instead of accounts, and the 11 delegates with delegators (`0x490aac77`, about 148,000 authorities, first) get account cards in #3824; #3824 filed six (#3858, `0xab34b69b` $10.2M first), and the authorities public data couldn't address are #3867 |
| Signatures relied on and checked later (PQ-15), beyond the study's replays: vouchers, tickets, channel states, signed results, fraud proofs | Code that recovers a signature and pays or punishes someone other than its signer, in a call the signer does not make: verified-source search for redeem, settle, challenge and slash functions, then the two-step shape in bytecode | #3424 (known shapes by address, not a full verified-source name search, 2026-12-18): 2 candidates in #3458, confirm task #3464; #3460 (bytecode: linked libraries, ERC-1538 and diamond delegates): 1 candidate in #3474, confirm task #3480; the full name search: #3512; 2026-12-19, unverified bytecode by deployment block, #3661 (to 16,000,000) and #3662 (from it); escrows and wagers released by a third party's signature, #3668; state-channel adjudicators shaped like Lithium (confirmed CRITICAL, #3753), #3739; #3788 filed 25 unverified channel contracts (#3814) |
| Solvers, fillers and relayers that submit other parties' ECDSA-signed orders in one batch (the shape of PQ-23 outside ERC-4337): one signer taking code voids the batch at the submitter's cost | Settlement code that recovers each order's signer in a loop and reverts as a whole; who pays for the failed transaction | #3425 (Sourcify names, 2026-12-18): 3 candidates in #3459, all refuted by the confirm reading on #3463 (Permit2 asks a signer with code through ERC-1271; CoW's owner can already make a settlement revert); their removal waits for its second reader, #3495; 2026-12-19, the rest of the code: contracts verified only on Etherscan, #3635; unverified bytecode by deployment block, #3636 (to 16,000,000) and #3637 (from it); #3637 (from block 16,000,000) read 99 of 1,015 active codes and found nothing; the 225 batch-like codes with no ERC-1271 are #3694; #3694 read 177 more and found nothing, so the batch-like codes of that range are read and the other 739 have no batch-like function: answered for unverified bytecode from 16,000,000; #3635 filed Lithium (#3689, re-read as PQ-15 on #3700), its capped Etherscan terms are #3703; #3703 replaced the capped term search with a selector scan and filed one (#3837); what a selector scan can't see (unknown names, library and assembly recoveries) is #3842 |
| Proof and re-execution systems other than the OP Stack that take a precompile's answer from this chain (PQ-22), and any other system that reuses a recovery's answer outside the call that made it | Code that calls a precompile address taken from calldata and keeps the answer; the dispute and proof systems registered on chain; relays and settlement systems that store or forward a recovered address | #3426 (the dispute and proof systems registered on chain, 2026-12-18): none beyond the OP Stack; #3541 (the PreimageOracle interface in bytecode): 90 dormant copies in #3564; 2026-12-19, the second half (relays and settlement systems that store or forward a recovered address): #3639 |
| Payouts only to a caller without code (PQ-26), beyond the first pass, and the accounts already refused today | `CALLER EXTCODESIZE` before a transfer of the caller's own balance, in code that holds value; then the accounts with a balance there that already hold an EIP-7702 delegation | #3427 (verified source, 2026-12-18): 14 candidates and the refused accounts in #3465, confirm task #3467; #3514 (the bytecode shape, unverified code and the 186 FoMo3D-family leads): 174 candidates in #3544 and #3554, confirm tasks #3557 and #3558; #3563 (hits under 1 ETH and the leads left): 11 in #3565, confirm task #3569 (first pass: #204, #250); 2026-12-19, #3514's matches that hold no ETH (tokens, NFTs and staking whose holders' own balances leave only to a caller without code): #3642 and #3643, by code hash; the verified FoMo3D cousins it never read, and gates written with `EXTCODEHASH`, #3658; #3642 (code hashes 0x0 to 0x7, replayed with code `0x00`) found nothing, so its retry with a real wallet's code on the ERC-1155s and low-activity tokens is #3685; #3658 filed 12 games (#3681) and left its whole-store pass's other holders: verified, #3690; unverified above 0.1 ETH, #3691; a pass with stack tracking across blocks, #3692; #3685 (tokens with a real wallet's code) found nothing, and the non-token matches it left are #3714; #3643 (0x8 to 0xf, window 1) found nothing |
| ETH that leaves only by a 2,300-gas transfer to the account itself, where no signature is involved at all | A `CALL` with the 2,300 stipend to the caller or a stored user as the only way a balance leaves, in code that holds ETH | #3428 (2026-12-18): whether such a push locks depends on the receiver's code; its evidence, re-run by another family on #3455, waits for the owners' decision there. Today such a lock is filed only beside a signed path (`unfixed: no-signature`), so the task proposes a pattern with its first entries (`/pattern`), which the owners review |
| Checks that run where no vouch can be set, on a signer that is not the sender | Among the contracts of covered patterns: a recovery inside `validateUserOp` or `validatePaymasterUserOp`, or an ERC-1271 answer other code simulates on its own | #3429 (inside `validateUserOp` and `validatePaymasterUserOp`, 2026-12-18): 27 cards at stake marked `unfixed: no-vouch` (#3471); 296 liveness cards of that shape held out of the sweep and sorted in #3579 and #3580; ERC-1271 answers other code simulates: #3591 (2026-12-18), nothing to file: a checker asks the signer's own code, and the one nested case (a Kernel child under a parent's ECDSA root) is repaired by the parent's owner by direct call; 2026-12-19, the same recoveries in code with no card (#3429 read carded contracts only): #3638; #3638 filed five (#3686, #3702); its 91 bytecode-only and 110 unclear families are #3706; #3780 filed 49 from the 110 unclear families (#3804); ERC-7579 validator modules in use with no card, #3845; #3845 filed one module (#3852), and what it left is #3855; meta-transaction recipients a user can reach only through a forwarder, #3860 |
| Bridges and cross-chain messaging (systems around contracts, first): a verifier that recovers its validators', guardians' or oracles' ECDSA signatures in a relayer's transaction, where the users whose transfers wait on them lose and the signers do not send it, so they do not vouch (`unfixed: third-party`), unless a function can replace the signer set | Each bridge's and messaging system's verifier contracts at a pinned block: does it recover ECDSA signatures, who submits, who loses, can a function (not an upgrade) replace the signers, and what it holds; the ones without a card | 2026-12-19: the 25 largest by value, #3640; the others and a verified-source name search, #3641; what #3640 left unread, #3676; signature-gated claims, mints and rewards whose signer is fixed in code, #3683; #3640 filed two Wormhole entries (#3666); #3676 filed 14 notices (#3711); six AVN-family bridges #3844 found with no card, #3866 |
| Keys shared or revealed by design (PQ-35's shape): whoever holds a link's key, or reads a revealed one, can give its address code, and every recovery to it is refused | Claim links, red packets and gift cards whose claim recovers a per-link key; atomic swaps and offboarding that reveal a private key on chain; other deployments of the PQ-35 cards' code | 2026-12-19: shared keys, #3663, answered with nothing to file (a link's key holder can already claim the whole deposit, so blocking adds nothing: at most a migration notice); revealed keys beyond the study, #3664; #3664 filed two SwapCreators (#3697), its remainder is #3707 |
| Oracle data signed off-chain and verified by its consumers, where the authorised signers are constants in the consumer's code: keepers and users submit, so the signers do not vouch, and the protocol's users lose until an upgrade | Consumer contracts that recover signed oracle payloads against an authorised list; where the list lives and who can change it; what depends on the price | 2026-12-19: #3665; #3665 found nothing new among Sourcify-verified consumers; Etherscan-only and unverified consumers and Entangle's `PullOracle` proxies are #3695 |
| Copies in use of the uncovered patterns' cards that no card or list names | Each card's code hash (the designator for EIP-7702 cards), every address running it at the head, less those any card, list or `no-card.tsv` names | 2026-12-19: PQ-15, PQ-22, PQ-23 and PQ-35, #3669; PQ-20 and PQ-26, #3670 |
| Validator data checked in today's BLS-era format (PQ-25, no signature): EIP-8530's validator records gain a field and every validator takes a new key, so proofs in the eight-field format and stored BLS keys stop on the fork day until the contract is updated | Code that reads the EIP-4788 beacon-roots contract and proves validator fields (EigenPods and what is built on them first); registries and deposit builders that key validators by a stored 48-byte key or its hash | 2026-12-19: beacon-root proofs, #3678; stored keys, #3679; #3678 filed six (#3696) and its unread rest is #3713; #3679 filed five (draft #3704); validator BLS keys and signatures checked with the EIP-2537 precompiles (proposer and preconfirmation registries), #3762; beacon light clients that verify the sync committee's BLS signatures, #3763; #3762 filed two deposit contracts (#3815), and what it left (an unverified messaging contract, computed precompile addresses, a name search) is #3826; #3763 filed one (#3825) and Telepathy's PQ-25 card (#3836); what it left is #3830 |
| Operator networks (restaking AVSs, oracle and keeper networks) whose operators' ECDSA signatures an aggregator submits, checked with plain `ecrecover` | Service managers and stake registries, and what depends on their results | 2026-12-19: #3827 |
| Account-recovery modules whose guardians can only sign, checked with plain `ecrecover`, so a guardian with code blocks the owner's recovery | Recovery modules and wallets with guardians in use | 2026-12-19: #3828 |
| Reward and airdrop distributors whose Merkle-root updates carry a signer's signature that a keeper submits, where only an upgrade replaces the signer | Distributors with a signature argument on their root update | 2026-12-20: #3844; #3844 found nothing to file |
| Staking and rebase oracles whose reporters' signatures anyone submits, and whose reporter set only an upgrade or the reporters' own quorum replaces | Oracle and keeper contracts of staking, restaking and rebasing protocols | 2026-12-20: #3846; #3846 found nothing to file, and what its selectors missed is #3856 |
| Data-availability and attestation committees (validium DACs, StarkEx committees) whose members' signatures the operator submits, where only an upgrade replaces the committee | Committee and availability-verifier contracts and the systems that use them | 2026-12-20: #3859 |
| For each family above: the accounts with something at stake, at a recent block | The contract's own state and logs (balances, stakes, open channels, pending tickets per account), and whether each account has code or a delegation | #3430: the study in #3461, its verdict task #3487; the PQ-26 games' refused accounts are on their cards (#3465, #3544); the PQ-26 games and PQ-20 accounts confirmed since 12-18, refused today at the head, #3671 |

## Lenses that found patterns

- **A primitive**: which pre-quantum scheme the code relies on (secp256k1, P-256, BN254, BLS12-381, KZG, RSA,
  ed25519, the Stark curve), through a precompile or in its own code.
- **A trust root**: whose key the contract trusts in the end (a user, an operator, a committee, an issuer outside
  Ethereum, an admin who can replace the code or the verifier).
- **A protocol text**: what a proposed change does to deployed code (EIP-8151's price and code check, EIP-8141's
  default code, consensus leaving BLS), read at a pinned commit.
- **A lifecycle step**: deploy, register, upgrade, recover, exit, freeze; the rarely used step is where a fixed key
  or format hides.
- **What a quantum computer reads, not only what it forges**: secrets encrypted to a pre-quantum key, public keys
  published before an address ever signs.
- **What a proof proves**: a proof system can be post-quantum while the statement it proves checks a pre-quantum
  signature.
- **Looks migrated**: an account or a contract that added a post-quantum path and kept a weaker one beside it.

## Methods

Bytecode constants (curve orders, field primes, NTT moduli), deployed code that embeds a verifier's address, the
callers of a known contract in traces (XATU records no internal call into a precompile: start from code, not from
precompile callers; #365), verified-source full-text search (Sourcify), a team's own deployment files at a commit,
the protocol text at a commit. For a messaging protocol, the contracts its endpoint calls on delivery, then which of
them move tokens there (LayerZero lockbox adapters: a `transfer` inside `lzReceive`, then `approvalRequired()`;
the DVN config is a raw-`data` `call` check on `getUlnConfig`; #377). A scan's flag says where to look, never what
is true (LESSONS.md).

## Questions

| Question | Status |
|---|---|
| What EIP-8151's price and code check break on mainnet | the EIP-8151 study (`studies/eip-8151-impact/`), its queue in `review/` |
| Code-size gates: what locks out an account once it has real code? | #204: #250 |
| User signatures verified without the precompile (secp256k1 in a contract's own code) | #205: #235 |
| Validator keys and beacon-chain proofs when consensus leaves BLS | #206: #239 |
| Post-quantum accounts that still accept ECDSA | #207, done (LESSONS.md) |
| A bridge vault released by a FROST group signature checked in Solidity | #247: #278 |
| A proof whose statement checks pre-quantum signatures or keys (zk light clients, in-circuit EdDSA) | #266 |
| Stark-curve ECDSA checked in Solidity on a StarkEx exchange's registration | #267: #285 |
| Do the post-quantum verifiers on mainnet implement their scheme correctly? | #268 |
| DNSSEC proofs in ENS: RSA, P-256 and SHA-1 on the path to a name | #269: #280 |
| Public keys published before an address signs (stealth-address registries and escrow) | #270 |
| A secret revealed on chain and checked through `ecrecover`, under EIP-8151 | #282: #296 |
| Classical weakening of elliptic-curve and pairing schemes (a category of its own) | decision #283 (draft #281); census #307; filed #297, #301, #302, #303, #305 |
| Hash-based wallets that keep an ECDSA path, or reuse a one-time key | #260: #300 |
| Contracts that pay for a private key or a discrete logarithm (atomic swaps with point locks, key bounties) | #261 |
| Secrets encrypted to a pre-quantum key on chain that unlock funds (note backups, sealed bids) | #262 |
| Keys nobody holds whose public key is on chain (keyless deployments, burned keys) holding roles or funds | #263, done: nothing to file (LESSONS.md) |
| Passkey or post-quantum accounts with a weaker fallback (recovery guardians, ECDSA owners, session keys) | #264, done: nothing to file (LESSONS.md) |
| RSA groups of unknown order (VDFs, accumulators) whose modulus a quantum computer factors | #265 |
| Elliptic-curve points used as hashes or identifiers (point sums) beyond Gnosis Conditional Tokens: the other codes that call only `ecAdd` | open (needs PQ-30, #297; leads in #307) |
| Smart wallets with a P-256 owner that hold value (about 980 Coinbase Smart Wallets without a card) | #308 |
| Users of BN254 and BLS12-381 verifiers that keep the verifier's address in storage (rollups, bridges) | #309 |
| KZG openings in dispute systems other than OP Stack, Arbitrum and Kailua | #310 |
| Randomness from beacons on pairing curves (drand on BLS12-381, BN254 VRFs) and what draws from them | first pass: #326 (one entry); open for someone with traces (drand consumers emit no event to follow) |
| Another chain's validator signatures checked directly on Ethereum (bridges, light clients) | #324 |
| Paymasters and relayers that pay on an operator's ECDSA signature | #325 |
| Control of a contract by a plain ECDSA account (admin, upgrader, minter): in scope? | decided in #362: a verification module shared by many accounts that a pre-quantum key can replace is PQ-29 (#480); the rest of that control is a study, not cards (#476: `studies/control-roots/`) |
| Ethereum tokens backed by assets held under pre-quantum keys on another chain: in scope? | a decision for the owners |
