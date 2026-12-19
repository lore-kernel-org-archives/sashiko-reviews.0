Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797658717;
	b=IDF2aRhB7/CxffboJQdkiBSMCkJ/9oFrG5NIQilY21FeJglJjBvsIOHWrbfl3WCjp/RF
	 Zz2MCD/96XJSZaFod8KbEXlC1DVQ5NzkXfD3evUxLy0yGrTLsc37MU4CJOwhRY9SHEG5Y
	 5ILoBiVxrLNIf2noA4E8ce86bYdsEoD5HKpAYOwtzvYw8zueGT25DKGXVsL/2tAUyL7gc
	 kA3PaI0cD6JA53Paz5PgUtkWpJUyRcpvTYqffnhfezscX98B2KQ6iYtRG3y7WaeF+Xb7v
	 Nz3XxVHkh/saTaR7v+lcSjdIk1rac5KwtPfdeaLuWw2KO2DCuDXgRcGj8NW+JqrXYGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=zsd7Cvy/PEuRI102LR68tMdvbUqOTvfF+IVYDTG/1Pk=;
	b=UPya8RrCyhEA4Y71Uqf3qZNiFvaG+R5/b0ujkha1CXstUzFzVh+23K/qDnyrtc7aUP1h
	 ujvhPsKVkYWKT2RStB5wJTqGLmd3DBbkBc/Q5zvMHCyoBNIQyGUCdhsysLSZy+Tace9iz
	 08fgIF4WcXeuHQQrT1A4YuVz2dIjOIopzRYcooYYIYPMQ60OawCivH9ydKj5wbYbcum/i
	 hU66wVu7E0S2Iz//KvilzrOBWCt8Atf4oGPakWg4FPmiAk8uI+VVmRFeU1cUaw4Q1fscD
	 DUod5UtJuul1tzvWEIKgF7EHn+lVunX75nIFYgMXILZ6rIpcOGI/FKx2oK9MiEIsvIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p+d8NCg5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF126606A32F
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 05:38:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF126606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p+d8NCg5
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so22728605e9.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 21:38:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797658715; cv=none;
        d=google.com; s=arc-20260327;
        b=OPm/As7cgDUhuLD+PPA5ezrHb7yZ8IwM0mVNIWJhJIjaIjGw/vnd2XjHrtXtw4zNBb
         yGqJKWhehwqgqSUZdmO1Qc2brPShTt8UWw5X9GqlRJiayumyj+hmvc1b13LLf6Xz+M9Y
         PJCbpmnAPASdeFllRkfevcnqrAuG6HK9RQeiEElrnoGZOx4ll+3MTCxiPrLs1GPdDBB2
         MGj9RdZ7KmgSJX4CrOTb5zLhXz+jHF8g3RH8545qEewCHFXWupGg9mepycLdb26XFBtp
         6zsRJbbeV0ZbvrfSOf2dp81UtuvC3+Pre/zNpfjOms+BzeZPQ5OHT7Ktgi75yklrNePF
         xAZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zsd7Cvy/PEuRI102LR68tMdvbUqOTvfF+IVYDTG/1Pk=;
        fh=+Vq7gs5mu4D8hQE7FUC7z2VKWVx5sjRkETZKFxQzYsw=;
        b=A1wWrHy8y8ZPUz2h/zWOA2tnAS63fe5FjMJ1RVThVxSjPYTEEjGDKvmwPH6676Tg4i
         Lf6aZJquIGlpkM38c6o8iTeMG51JRl7QMEttmUXzgQ5sywcHQZNAt5iJkHlvLPEsR5Zx
         OnH9lHvKKCtIhX2EbBNsWz5ZN0A8C9GH1b/oINBVQKo4X0aafyVgMxRQCqdPNQWB2xt0
         HNeY9zIdDSt20DgYwzgR+cpAHG7o227DTkOQ+kie2M8aQhp5bjPY4mDDEX/+i0Vt6hbv
         Ey/pjsbMzsbmbuKM3AN5stoJht3POZFpZ1jo7moM9hKUsUML/Fi5hnKoDO5opkYkid6t
         fhZg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797658715; x=1798263515; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zsd7Cvy/PEuRI102LR68tMdvbUqOTvfF+IVYDTG/1Pk=;
        b=p+d8NCg5RWyLTFMtDvuUQzKwIOkKVg+H59NI/NWkVZZVSC6Rx8XlVZ62ifmuv9SCf0
         pF+vUNBfn7V7OpPMTcJje7EAi2YPi+G8s/a/3Ef5rRDAieWLPMe01yaIahFkcTR7oYYN
         bZdOfmG3SER7/Vmk7SKhf+fPpzACBhsCB3gXxszgkkZLdOIxB1Iu6T1q9DGdjhUs8fqd
         u5BWHT/KP5nPXHZfBDb1f5tgClEkMAIFniAVUjpvtjIdQLuq3zNeqaSjRSzkuxt0Nwxo
         qPs5mGEWoYBYVZy96KoJ8sZt0gZ/JviC+yadpC3TVKNjmr2yJBIPjjEIVJzY9NtbJYTH
         xo6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658715; x=1798263515;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zsd7Cvy/PEuRI102LR68tMdvbUqOTvfF+IVYDTG/1Pk=;
        b=FqaPjoI9TPsPrAqeV8vKJQ3m5Lv2s9pvNgTDzrfCIhRxtxJX9zsw6PG5DW+DGVpaTw
         HqqhD7ncYsnlypwxtdOKM01gR7cqpvsP4DFsi2a+dPo14tEK4rQ2Iw2gMlyoZCREJXxT
         ibsW/ZRm6/foxI7lSLkvUBOQtHkq9lqY7TTaqtjOAS/iS4+NWFnLYxwke4NBpO2PJ0SH
         KaujaIKjlkUADlUeGC+ljjFW4uj0/Fp3trh78vmCYyEYBYkyCiPashdfjrd2SvZDfzfd
         UEC09nx2IJ3sOr0FHY7q+ar6Qdh/zafS/aSoNAkoJEGKVO7c0ByQi/+76skWn4+9M/30
         WwxQ==
X-Gm-Message-State: AB4q+uFSHatGX1EnCT+Q142XwvVRksHFfymTwEFYZ/TZNQ6pS6L/iBeb
	0e5D2MjaaqOUNATkEEajMaa7q2KKG14q3lucOZ6Y3A80v+OCsQznFJFaSItYDA09mDrEoly9zbf
	RfttM0JHXQd4uewUbTKzZkpAFRLEXbnCAr71KXQgoCD6NL5kdkwj/NSHKZw==
X-Gm-Gg: AZFdTZdBGx5ARSbOD5ncblLR6sUTMGeCYhO3ulY2hKGsWxZjCDxu54NYH7HPBCGe3iu
	0z1U7nga7txgRqXUv7AurfDJdBrxA9IBAIiK6afXi//Tibdki6qIxccAwv4gCb1nJqtASz0AYBh
	73c6RzOHj2xXQPk2GQK96FR1sIcKcTCWtTB40N6Oe5kKHIGchxm5XmRxOPBsq9n8YhhrqknJSE6
	ZUvi635OsEOQRIaiBongw45Xw0OkUPv9W/rcHpDThEUfS/pwPxQMvTjGvagf7Xf3FOyQ3/+Vgs/
	P1hrPX9UbKRhgXfKOqamehd8L/18Sbbi+p9NJ4KUCsNgOVxxEmejb5KKJoryogw3Pl3We57Opf9
	jxwDYbd8ppw9YijTtZ+fldg4aydzWMVJdFPP1gyIPPvqj8hlxgHyaXxhohD8MtKm9iW9MHKB5Qn
	z0odmHGqz/K3tOMFMxtCyYCq431Xl1Nap9ujM6Lfp39RmM3V8GHcVlnJD1UzUu6Z91Gdf+hEK5+
	U8CFSTP/1M6Zv+EijBYBFjdg+N8awRLZRRPJ5SxoyUwkmfbFOg8WUFKFvPhABQFw61aDuFW6fuB
X-Received: by 2002:a05:600c:c16d:b0:4a2:a9:ed87 with SMTP id
 5b1f17b1804b1-4bdb2557c63mr7843385e9.19.1797658714673; Fri, 18 Dec 2026
 21:38:34 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <ayTduu5ftLA6KXVt@gpd4> <20261219015402.2067499-1-jstultz@google.com>
 <sashiko-outbox-278906@kernel.org>
In-Reply-To: <sashiko-outbox-278906@kernel.org>
From: John Stultz <jstultz@google.com>
Date: Fri, 18 Dec 2026 21:38:23 -0800
X-Gm-Features: Aa3M54rKHQQmvM9kRkP2ddmUpF2IPQf2qnjiX2-Ixs2T5kpSKFdYDOpE8oaq7O4
Message-ID: <CANDhNCqbaU2g8AVob7vsyvgvwRFUBf1qnRGdv5aec3jzdMRjrA@mail.gmail.com>
Subject: Re: [RFC][PATCH] sched/proxy: Replace proxy_reset_donor() with proxy_reset_idle_donor()
To: sashiko-reviews@lists.linux.dev
Cc: sched-ext@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 6:14=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> [Severity: High]
> Can a concurrent proxy_reset_idle_donor() crash yield_to() in the same
> file?
>
> yield_to() loads curr =3D rq->donor before acquiring double_rq_lock(rq, p=
_rq)
> and never reloads it after locking (or after goto again):
>
> CPU0 (yield_to)                   CPU1 (proxy_needs_return)
> lock(&p->pi_lock)
> curr =3D rq->donor  /* donor D */
>                                   lock(&rq->__lock)
>                                   proxy_reset_idle_donor(rq)
>                                     rq_set_donor(rq, rq->idle)
>                                   unlock(&rq->__lock)
> double_rq_lock(rq, p_rq)
> curr->sched_class->yield_to_task(rq, p)  <-- stale D with rq->donor =3D=
=3D idle
>
> The class check passes against stale D, so yield_to() dispatches into D's
> class with rq->donor =3D=3D rq->idle.  For fair tasks, yield_to_task_fair=
() ->
> yield_task_fair() -> update_deadline() -> __calc_delta() divides by
> rq->idle->se.h_load.weight (0 on 64-bit), crashing the kernel; for
> sched_ext with CONFIG_EXT_SUB_SCHED, yield_to_task_scx() hits a NULL
> pointer dereference on scx_task_sched(rq->idle).  This is reachable from
> KVM guests via kvm_vcpu_yield_to().
>
> Loading curr =3D rq->donor inside the double_rq_lock() critical section
> after the task_rq(p) !=3D p_rq retry check would close the race.

I actually already have a separate fix for this in my tree, and its
preexisting anyway.

The other medium ones I'll have to look at more in Jan to understand
and compare against the rest of the fixes I've got.

thanks
-john
