Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797453161;
	b=qalUjvWTFUWk0BnkDBmfzT7WPWe0dv1Zi7n3lK6aZ+Na23vhgVNDkZ7K68FxJQ2B+6j1
	 Q86SvjiQv0Hs8142nx2qKyRrMwoCaM2I//JZWf4Ef2uZX03S54on3yAXD2/BqRhpSt+ii
	 yleXddMiQhL8z0Fi5WObtgaw5otTRRQHgNhVh9YF4rP4XvaCINGTxPa28xzmtdGRGrVM4
	 yL9gaz0UPkCQtiZ9ahyrfqRNEPJnPysTVkfKT6ogcjs+jXQbDXG8MvzbwH/w1OnvokDNQ
	 MVMch2fASNa8QtbJTSfMnXzS1LLiIxYOOj66ncY1bpDIAbDassqYuEAqL6fhHg+aoAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=eIHf5EBr4qPzFMo+Yx/qHG0L2PYJDumxQTAt8Qy1wB0=;
	b=JjAe22APzI0MfWAlb0HSVbRRwuNK3Z66dFNWGVjFupuh823tllANhxWsjBYTNCdZ6Qlo
	 rzsrLrlV4+31vM57vXZVVMQ4YF9yS7ygp/TOa3xQnJMOZNhSxid+O3DyZmmRFPmliCjE+
	 /exQw0GMG4DP0DCBcrT3EIqB202IVE/M3KOz67pqnZ5JrFvBMoT+sbi3NUoCrAj50hYQo
	 mZu6jtuR/wSGkQIOmbweqygNgZoD8YwQBTSzAjhMgHO3JBl8FaCHiXev3jkdpRM914oS5
	 z6wymaToRrWZYi6QfS/YFjxYrnumYRKo6uKWmq/vERa/95g23Ftx00cgaDTUlA8ttEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S1RdsI1x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A63606A69A
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 20:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28A63606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S1RdsI1x
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b7c4178744so11409167b3.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 12:32:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797453160; cv=none;
        d=google.com; s=arc-20260327;
        b=I/rc97pQFqOfT3HyBQhmlREPoYVVGohpgw+t/mWftzN29gfnQsH90j1dTnRpv4c+5u
         Nuf12bF6YygkFGNd9+dKtDq48dYSBeldPaOlTWToMKchMNVGrwkmIPXOZpJsVULwiN4k
         NmbXKDC1bgEAaRPOOhmDDq/pom6yNqfiIPYVglZXmZwfkUs8zbJt7VDKs7UEF9ZReLaa
         JVW76PNWGyzviyhLbIUyEH9bgaKjX1a+1yyg6q1RXVdmRdWr0Njo5tE4cwdGuiZTnWn+
         FZp+7E2mkCWMbWJCPQ/iIOBaGZIFu84upuI3Nwj3J/LdJ62JxwDHvnidtwHX78tNUMC7
         jpHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eIHf5EBr4qPzFMo+Yx/qHG0L2PYJDumxQTAt8Qy1wB0=;
        fh=bN3WHTlzXcVIr2RkgMpk3NXK/DwXOefqRaFpMbeYf7s=;
        b=RFDIsyUgshByN6faViTUG8v+X21S5kZZH3z6WO6z0Myv1asi3MS9vQ1Dj2UnVKMal0
         FL/nHkV3W/I0kxabuwh2e5CQJCxuIQs9OJ2Sp0IFkkard/sQyeNIw7eyqyczGjq+1/IQ
         gBXKIBNJWjzR2JgnOrAwVKa3+X7QyHJo8/KMb/+JUDITLB37f6AjpoNiQxjfGXGXK+qJ
         Z3QNMx4xlbYOzKabtaMKLFTlITOrQEyij80dIFx2ww3f/LGgM+asDlIQWXOzBqHMVhrC
         7OM4o6NtpPkJbXys9MD3Ko1QQv9gVAy8vd05cW52MZoM2rh4+1yIf20jm62SoFI8yrqm
         E4dQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797453160; x=1798057960; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eIHf5EBr4qPzFMo+Yx/qHG0L2PYJDumxQTAt8Qy1wB0=;
        b=S1RdsI1xYI946Wyi7rRJfodYsz8Nt3VZoZGmo3ReKDSunfBJF+03hRDv2HRe0s4SPQ
         P7L+lxtxHomx85pcWSLvFoy7TSkiqU4dAw/3nwGnEuszTHiuBS8yS7lPiHHCifLSROp9
         UJEGgcl01doq2+qYILECYJ2OTHUe7jG8AxYFaxHOJE6Prx57Fb0+yn27dh8QFXrrlcyN
         zJ+0CRIc43isVHFEvaoT7njtOgu5uHSUebiL69oPj/gdimq1rcCsvLgW755+/mO+g5BV
         o4orP9VMp1fCvqe04qGkvDEJaAWDzMcubRONaH2vPoscon5BF48b0J58C3/SUHbTmGIk
         3uuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453160; x=1798057960;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eIHf5EBr4qPzFMo+Yx/qHG0L2PYJDumxQTAt8Qy1wB0=;
        b=FpTM6lS4aeiZ4mCC5HZyrtBL70h3bMzifLaSmbsGekw0TbftoR8vEm8CuXqZUEnshz
         xlvk74zPNd9NdpxZrtW9zcHV4g9hZ4fXXRGWgBdyB+tyvoCkyYhDhdifwV9zDUclHouu
         Wl/m5PeoABkOoLY+dptBqeXyN32LcHW7tUK4RoIRyyB3VY5xjcKCxCfWJt/xs2GssVhu
         KrSwoUnDRXq6Y/t42U6zyu6sN5IBDp97y7VBGeFXVPeT8HMO4ZQVC3G4o0W6r6M2/L40
         yGR8R0To6D1mB58Idn163ThleOSq2gtoC9884pDJoghM87DcKkQ2NRhJcGMIkZkOGqgS
         /iNA==
X-Gm-Message-State: AB4q+uEMPK6zdlrV02PGv5LAXGhE9aVbPOG33Qk31l37wmxJuylWUOS/
	lkkZ0sdIDJhl4yRJUOBaqV+u6PZr3hXbY0n19tIV0YKti2rjLNjr/qXKbY4fwzmUFANn7awyZeW
	rcGFbaXqN2i6jHZDoXLPCKMt82LKRXkmvBqEyCSU=
X-Gm-Gg: AZFdTZfra1e7s5FwkNJNNuiCe2Lw+7c8hP3K9Ti6V/kGG+9LuH2u3d33YqTKJJI4v7J
	4po1gCQudrVo+3BMih350MHj0KwBz13GevLycliulZ0D6ffC2QW4kkiUWD39v0FFzyt6YEkCiaq
	KIQA1SITmEa3EFi3wq7AzpZOm04LaOtNtt7DD5j4ogCPUMCXR24/sb9JiVNDfIpssutLPtYLQcl
	FOU1BMmSOH9+XawF8GVqxzAeWccelnUBg8RzEj/8WG8cdZajjQ8ucY7RodTaRCsh29t6aduQiu8
	ciWFc0tIR0bmqRWkYG3Q9r7oP/gtI9siKpouRrwTtlyE37skOpuQ9254aw1PaZQTdqptQsGNIGE
	pe1LTxR7dXQggI76GgPRD57fQIpvqOnlr1fdvvv8cVGH+PGr4l0U6SrSPZ3rSmR0QoyLkDurrst
	dXBGjhhJCIKGK++hE0rKBxFi5UL0DZSnltoaVg
X-Received: by 2002:a05:690c:a858:20b0:8b7:c136:fa9b with SMTP id
 00721157ae682-8b7c1370675mr7809257b3.79.1797453160001; Wed, 16 Dec 2026
 12:32:40 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216-drm-print-rd-mostly-v2-0-64906b347d03@gmail.com>
 <20261216-drm-print-rd-mostly-v2-2-64906b347d03@gmail.com> <sashiko-outbox-273787@kernel.org>
In-Reply-To: <sashiko-outbox-273787@kernel.org>
From: jim.cromie@gmail.com
Date: Wed, 16 Dec 2026 13:32:11 -0700
X-Gm-Features: Aa3M54rtFSfpqbFRBfSyABQQlH2ZGtgMLOEAZXHehJhU1cHkbKVGwsl8QFZqYgk
Message-ID: <CAJfuBxwi-NWhprhnFTjL_Mz9TAoUDeQdnU2ZU8196p+GBmk=sQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] drm/print,dyndbg: restore __drm_debug to uint from ulong
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:57=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> >  #if !defined(CONFIG_DRM_USE_DYNAMIC_DEBUG)
> > -module_param_named(debug, __drm_debug, ulong, 0600);
> > +module_param_named(debug, __drm_debug, uint, 0600);
>
> [Severity: Low]
> Should this patch also document drm.debug in
> Documentation/admin-guide/kernel-parameters.txt?
>
> This changes the drm.debug parameter from ulong to uint when
> CONFIG_DRM_USE_DYNAMIC_DEBUG is disabled.  Because kernel-parameters.txt
> already has a drm.edid_firmware entry for the drm module, drm.debug shoul=
d
> be documented there too (format, behavior, and applicable architectures).
>

drm.debug is documented via MODULE_PARM_DESC (and DRM is tristate);

IIUC, kernel-parameters.txt is primarily for builtins
