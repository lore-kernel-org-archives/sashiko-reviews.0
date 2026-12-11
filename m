Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991093;
	b=czmAScvsnHTFladETcJh3314g5Y/jE5wmd6F+EQXOrkJY9tsdpNSzdwBq9shdAjgTFS3
	 Ff5xkmwci8cyQXUr4rijKCkOvA3i4SCJabUcFEroMgKlg5VCYS1rbrJvDkVZEnGlJo6G3
	 ee1sgnkKOreyirgadml2mgiCp3keFQPYFQCqrKuawIDUS/ApfXNgTccMFFiM/6p8ojUFo
	 WGOKHQvuAvNSqHoMQbmrdQ+5JxpMofkrpBp7pniEPLjXAzLYs0Ub+eX3+NxZApCmEcaLj
	 csircc0/H3uGPaQxoOp9PRcZMiv6wE5rCF3QSpQcDdVy1NUxZFg6wesUnj9YE98PAVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 In-Reply-To:References;
	bh=DhaCiPXrdHquSjdFyCspMMM9jHqcmkjpwxHb+FbiCRw=;
	b=pxpD9xSyqw2LMDBpB40PScgS1Af9SLVYQhA2puateH/vd7H7zaROxsSjWIPb3t9HzHLB
	 ickQlaPmQ8yCc1LNsaiodcNGFhvbeOJp+VL/kGvTEqVlyE3z4KoQJ6AtWWCQCyQ8KCMwo
	 Nlf2l0L0lEb3A5KWQiZrI8smkRpx6VxwqYMdaZwlgF8SVNCvXhaWL+qTOh0rPGt2GqbwB
	 Je+/srPa/Oq3zEK5udWpzIsONBY0RDO9nHm81ZVRil+S4HZ6mGb7IqmSirNk5f6x61H9v
	 uO6c2iV55Z5CF29QSBqIT3vc7AR8JPIzzcEwg7lm+1dsrFb4sGhcLhSpkxDQE6HrEBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lW1/9xrr";
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC41606A68B
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 12:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FC41606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lW1/9xrr
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5235be7be9so95192866b.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 04:11:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796991091; x=1797595891; darn=lists.linux.dev;
        h=references:in-reply-to:content-transfer-encoding:content-type
         :mime-version:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DhaCiPXrdHquSjdFyCspMMM9jHqcmkjpwxHb+FbiCRw=;
        b=lW1/9xrrLT8qSP6JCUAq4W8Cd87zaRRnvGUr9fOtGUHt7CyveKst+Fa3AGYkI2WjXx
         I/gbrDp+toi0RQ1xu1fMbIhHM5vfrxbBMm/22Vag58AeMdTPHdxygD8bxVVZg5ZLDj5A
         HhT/May5VA+g4SIOwKhe8lmjFh1zPHzX7TrLnPPPI2hMEt731cSHX5crlr6opgTH01Dd
         aHwFJXNgZyqJdsot5aahqtg33rW+VsQYml940LVgvqfkPA3opMJM6no27bj1gm4b8WeA
         wrI/4n31LMvSEWZPL1C5UPMm0GcplOBuVSat32tou9xqU51o8OCggLFmRhMDiI+g1LUV
         I83A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796991091; x=1797595891;
        h=references:in-reply-to:content-transfer-encoding:content-type
         :mime-version:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DhaCiPXrdHquSjdFyCspMMM9jHqcmkjpwxHb+FbiCRw=;
        b=wPi1/+zPK0UOWqZFXs06yXG1xNu51PaOMKgzcqgOF0sAVzJutRyyExkkTQHO/WYk55
         IvAvvEeRgSmLtDpRo37Uu5HA90aWFLn7Y4el47M5SzQXiaHJXammgVTq4L0x36wagd0+
         UvIDdeEBhCJbdIIYTOMrWPMQEv/OgRix5nybCJj/KYerwsek6OvZ0+4osVDR8dAlcFiR
         grfqYtOXEecaG8S9Po/6xfBA4pn/Nsjalsc/4rvmDA6usmTrJ18pRMPOQ2N6ewLQBNPP
         6r1r1+qEvm7xxo+HySVxCnZ+71NP8J1RL1B+SE0NrSeCfGiFugXHhUCR0wBwQAHCoWb+
         b7/w==
X-Gm-Message-State: APuU4Z/DBw4jAMQPfBQ5fARA36B7us14YJFF8gcjHT+RnqKbsFmWv8iU
	bd0Gn9HF1gebbH76Ol1IUBJ4XhOfKyNS4tKpUsOmP/5h1UC9W86xd29jQqlCbjFDhho=
X-Gm-Gg: AZFdTZffy1oxd/ubyVqNjjbZRHDq/YMREfW85pbI6hv9YsD97za9EkeARXPtZs3mp0I
	JNhRNTaUpMFekt6ZjoKBS6HQU+TT2pNvGQCmzpwwivniqPyvVRy5FIL+EIn7Uh9f0SOceDgTLw4
	uYylFAFSK29Tu49UHlZXKof6AmgRDwiDCt2Gv2y9OWIo7BhWchuJh5RSzza5QaqA0ZQkt2DWsIW
	iMrwi2lLCoR5M4avoRWIJTbJVguQFBX78RdnacVcfrGI92NsJFCnmM+fe1jx5/2l8E8A87szTxD
	fDJ/EpUDLeWDzce8OJbi3QHm70B9pSwjhmijZj2RG3dhfuBDbeI3xOtb4QfOYvSYrSwMjQGZMhl
	Z5x1csEjciWLukUP7bJcEQYYzSBeJcigRuVxKfZdjVx3T5HNcaPlpM0nfKc9IEbWrDdN4USmb8w
	iXU3txH5TmlP7NHje+eUytseD5Vj8Cyzdszc54HRaC15odpn677w2fBcZfaUJ3fy+Y5pRSWUA5z
	iNmvASDk7DaTiHJSET0I5mSXcdl/QuJrWqaPup3Li/kV+tQJYsYSh7+3rMWF1dzEEsuSeT7WLNV
	dGPbC5R8qQD0S+AqkDyB
X-Received: by 2002:a17:907:8e88:b0:c55:cda4:af2f with SMTP id a640c23a62f3a-c55d1544355mr148308266b.47.1796991091230;
        Fri, 11 Dec 2026 04:11:31 -0800 (PST)
Received: from gmail.com ([79.137.174.228])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d094ff44sm77051066b.26.2026.12.11.04.11.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 04:11:30 -0800 (PST)
From: Alexander Lopintsev <cldlss@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
Subject: Re: [PATCH net v4] iavf: restore queues after failed VF reset
Date: Fri, 11 Dec 2026 15:11:22 +0300
Message-ID: <179699108213.26732.12249007405899648204.iavf-v4-review-reply@gmail.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
In-Reply-To: <sashiko-outbox-262869@kernel.org>
References: <179689058943.98344.10263372273141815599.iavf-v4@gmail.com> <sashiko-outbox-262869@kernel.org>

Thank you for the review. I prepared a narrow v5 candidate for the MAC
retry issue. The other two observations remain open.

For MAC ADD retries, checking dev_addr did conflate two different cases:
a synchronous ndo_set_mac rollback and an ordinary asynchronous retry.
V5 passes the synchronous rollback address explicitly. The normal AQ
dispatcher passes NULL, so a temporary hw.mac.addr/dev_addr mismatch no
longer suppresses that retry.

For each eligible entry restored from the failed batch, v5 also updates
the PRIMARY/EXTRA type. It uses the post-rollback dev_addr for synchronous
errors and the current hw.mac.addr for asynchronous errors. The exact
rollback address is excluded. Pending deletes and unrelated entries keep
their existing state.

I reran the same source-extracted C suite on Linux with GCC 13.3. Sent v4
gives 109 passes and 9 expected assertion failures. V5 passes all 118
assertions. All 104 carried-forward assertions pass on both revisions.
ASan/UBSan report no diagnostics. The new checks cover asynchronous
primary retry, stale PRIMARY flags, synchronous rollback and mixed
failed batches. They use userspace kernel/PF stubs; they do not establish
hardware filter programming or packet recovery.

The v5 driver also passed iavf-only allmodconfig and allyesconfig builds
with GCC 13.4, W=1 and -Werror for changed C files, without driver warnings.
The native v5 kernel booted and iavf bound to an Intel Adaptive VF
(8086:1889). The interface remained administratively down. Native MAC
retry has not been tested on hardware. The earlier Ubuntu-backport A/B
covered queue restart and has a different MAC API.

The configuration replay concern is valid. This patch addresses queue
restart after failed VF reinitialization and the MAC retry handling
required by that recovery path. Complete VF configuration replay,
including the pre-existing VLAN, FDIR and promiscuous-state gaps, is
outside its scope and should be considered separately. Automatic queue
restart can expose these existing gaps through iavf_disable_vf().

The retry policy also remains unchanged. RTNL is released between
attempts, but each attempt still performs allocations and IRQ
synchronization. The fixed two-second interval does not prevent repeated
inner diagnostics. V5 adds neither exponential backoff nor a retry cap.

I would like to settle these two review points before posting v5 to the
mailing list. Would you prefer separate changes for configuration replay
and retry backoff, or should they be included in this recovery patch?

V5 candidate and validation:
https://github.com/alopintsev/iavf-recovery/tree/main/patches/v5
https://github.com/alopintsev/iavf-recovery/blob/main/docs/validation-v5.md

Developed with AI assistance (Codex).

Alexander
