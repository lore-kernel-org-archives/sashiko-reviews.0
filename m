Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898069;
	b=l349m7bzHKEvWeH4YAyOq9rmXTOKQzoQIzpWa4sVg3wADCRc94zB5yBflPK01CEbKhdX
	 PFs6ayJGR+qssIx4DPeqCi713AjGAFzPlqYgUSW4AsnQAFCisCd2pKlJGbUyLVrlU48gG
	 iv72EeR4GCkUQXBvwAIRm7ELvR5GLNiKKfl2dvL3FP+69vhyCpbR47JjJfQJ7B5+tV7eh
	 KfCN0wyxejvcO6hN2LWA0OB5f+B2GrRRj7iIfH1BxBiNSghJA531gfseOdkXRmIV4alWT
	 1v4uc874iuFQJK/Ouh+5sqyKSJ6VlpOTJ7x8oGOoYxWO3TxgsSvlx+RxiCUAFltBRIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ZXsFyrRdPJPRPqXpK7sGZpdmeZwH86CpiEZOr9Qji4E=;
	b=S6nj3oUOgtLdYGW645jlxcExHR7eVHLJvYWMWEEtjvBj+OiJKbcjr16XRNr6mi668i28
	 5aMBymoXU4ngqsu3VxKSY3NSJYZvAdaSs3kyrOwOjfi+r0gTAyO+sjk8+OKkpRY1Rrggg
	 wfJrnVw4Hx5MKuq6Jw+mL03/tlS27gGSUFPbqg375ajAa2s70kKt21RdYmcDl0J+M/IAr
	 ZfDTotA73ckoDABJwtMazYsckiXDSIXU9MWSZYhz1sYUze+w5ItcdHoiYBAHL9X0v4rMq
	 op/WTS4kexaUOLbfFnSk/pACm6l/UAmgpwKFKuASdjvbpYJ+Skv9XgnipXA5ux24lHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DhGRaEnS;
	arc=none smtp.remote-ip=209.85.208.72
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com [209.85.208.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 570C9606A329
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 10:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 570C9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DhGRaEnS
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6bb067d094fso949830a12.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 02:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796898068; x=1797502868; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZXsFyrRdPJPRPqXpK7sGZpdmeZwH86CpiEZOr9Qji4E=;
        b=DhGRaEnSLNv6Zy5hFFxAUFqqlBsBluWNlfnD9NPq9MdWCmVFo6wQFmoLrKKg703Fxx
         RgUYIJ4e+xKYBY7mYypEzuvkMfljcK2IVD/A/n8+kAOmj1f2fOOR6G0fYLQbMlSlPvD5
         4TTpDK1PiYZeDC3GWHGi4T2hcNw+glkmzfs0+ZBVGPHvnlLiHkT6ZKw9UKn83HdZBROH
         XH94irzu/cRZ4vo1pO7fY5t1KEA/Q4x8O6rZTgKMBv1yoWLhss5GSYPSLVzp4mUnpLy6
         QZLDOuZS/bzpDfMKQlKc8/dyYb/YQ46tDZV8iqfTt3lQBG8lYL7Jzp7K7CQtnptBxIYv
         Yz4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898068; x=1797502868;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZXsFyrRdPJPRPqXpK7sGZpdmeZwH86CpiEZOr9Qji4E=;
        b=ueui3QeSy8sFuDUybYhNFyGJHxzuogwLJ5QCcyIhnY+rViHq0a9yEwHMMc7U51wBPH
         LX5nbKBNAtaRknenKkK7Q8Vmz0qiIsCqwL77krqifivlMYfjr9rZ9Kfj+01vGmFdp914
         IJc9PvOGt6GAT/DQhY8Qie30jef3FH+XgGefCIRmK3RyMibh3cScOyg/EqlvkmVvoWxN
         yw0g5e0kexvb9IjTeUPMPPVhtkeV2N36kDh1GrldAhkNlT2QwrJaV5k07+gnlcfDHjIE
         zrEh65jZXUgEXRua8klZ1djOTR6AzUfPLef8rnqbfUHHICreN1u02CWuUTWOjvaMBJtN
         Qakg==
X-Gm-Message-State: AB4q+uFCAMG79CmquPddVwLEDJ/CtjK6ukiY43YwYDGmvWABLPjTt2J+
	30Cc9GD0dRa2R3MAHXm62Uzg8kvotcCBF/+Uqcr29MIzCPZDzcYCRYuvfynqT+lUacwHbN4Jyf4
	gMoafPbBMA4RVuwtmkSK+CYYZhceLD2STTmP2kMukTwXNNxN8AP2HKSobcrgdoZ43GQVrVLBc9R
	K8EobSBSP8fmKE7Vbk4XkFEJcUHxnJwKBlQ29QT0iCOvstC1VqMSSYATG/NHg=
X-Received: from educ21.prod.google.com ([2002:a05:6402:1015:b0:6b9:36d1:45de])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:aa7:cd89:0:b0:6a9:8863:ada4 with SMTP id 4fb4d7f45d1cf-6bfd8af3153mr973741a12.3.1796898067522;
 Thu, 10 Dec 2026 02:21:07 -0800 (PST)
Date: Thu, 10 Dec 2026 10:21:05 +0000
In-Reply-To: <sashiko-outbox-259334@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261209164840.1867875-1-jpiecuch@google.com> <20261209164840.1867875-6-jpiecuch@google.com>
 <sashiko-outbox-259334@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210102059.1814923-2-jpiecuch@google.com>
Subject: Re: [RFC PATCH v2 5/5] selftests/sched_ext: Add immed_strand test
From: Kuba Piecuch <jpiecuch@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: sched-ext@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Wed, 09 Dec 2026 18:12, sashiko-bot@kernel.org wrote:
> In run(), both the tracepoint and struct_ops bpf_links are attached before
> fork_task() spawns the SCHED_FIFO spinner (rt_hog_spec), which loops forever
> when period_us is 0.  If the parent is killed abnormally, the orphaned child
> keeps spinning on sib_cpu while holding the inherited bpf_link references.
>
> Because immed_strand_ops uses SCX_OPS_SWITCH_PARTIAL, once no SCHED_EXT
> tasks remain the watchdog will not eject the scheduler, leaving it attached
> and blocking subsequent sched_ext tests until the orphan is killed manually.
>
> Calling prctl(PR_SET_PDEATHSIG, SIGKILL) followed by a getppid() check right
> after fork() would ensure the child exits and releases the inherited
> descriptors if the parent terminates unexpectedly.

Valid finding, will address this in v3.
