import { useState, useEffect } from "react";
import { Link, useNavigate } from "react-router-dom";
import { motion } from "framer-motion";
import { z } from "zod";
import { supabase } from "@/integrations/supabase/client";
import { useAuth } from "@/hooks/useAuth";
import { toast } from "sonner";
import { Loader2 } from "lucide-react";
import { Button } from "@/components/ui/button";

const credentialsSchema = z.object({
  email: z.string().trim().email("Enter a valid email").max(255),
  password: z.string().min(6, "At least 6 characters").max(72),
});
const displayNameSchema = z.string().trim().min(2, "Enter your name").max(80);

type AuthMode = "sign-in" | "sign-up";

export default function Auth() {
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [displayName, setDisplayName] = useState("");
  const [mode, setMode] = useState<AuthMode>("sign-in");
  const [confirmationPending, setConfirmationPending] = useState(false);
  const [loading, setLoading] = useState(false);

  const navigate = useNavigate();
  const { session } = useAuth();

  useEffect(() => {
    if (session) {
      navigate("/admin", { replace: true });
    }
  }, [session, navigate]);

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();

    const parsed = credentialsSchema.safeParse({
      email,
      password,
    });

    if (!parsed.success) {
      toast.error(parsed.error.errors[0].message);
      return;
    }

    const parsedName = mode === "sign-up" ? displayNameSchema.safeParse(displayName) : null;
    if (mode === "sign-up" && parsedName && !parsedName.success) {
      toast.error(parsedName.error.errors[0]?.message ?? "Enter your name");
      return;
    }

    setLoading(true);

    try {
      if (mode === "sign-up" && parsedName?.success) {
        const { data, error } = await supabase.auth.signUp({
          email: parsed.data.email,
          password: parsed.data.password,
          options: {
            emailRedirectTo: window.location.origin,
            data: { display_name: parsedName.data },
          },
        });

        if (error) throw error;

        if (data.session) {
          toast.success("Account created");
          navigate("/admin", { replace: true });
        } else {
          setConfirmationPending(true);
          toast.success("Check your email to confirm your account");
        }
        return;
      }

      const { error } = await supabase.auth.signInWithPassword({
        email: parsed.data.email,
        password: parsed.data.password,
      });

      if (error) throw error;

      toast.success("Welcome back");
      navigate("/admin", { replace: true });
    } catch (err: unknown) {
      toast.error(err instanceof Error ? err.message : "Authentication failed");
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="min-h-screen bg-linen flex items-center justify-center px-4 py-20">
      <motion.div
        initial={{ opacity: 0, y: 20 }}
        animate={{ opacity: 1, y: 0 }}
        className="w-full max-w-md bg-ivory border border-border shadow-xl p-10"
      >
        <Link to="/" className="block text-center mb-8">
          <div className="font-serif text-2xl text-charcoal">
            Wulfri Homes
          </div>

          <div className="text-[10px] tracking-[0.3em] uppercase text-stone mt-1">
            Admin Portal
          </div>
        </Link>

        <div className="grid grid-cols-2 border-b border-border mb-8" role="tablist" aria-label="Account access">
          <Button
            type="button"
            variant={mode === "sign-in" ? "default" : "ghost"}
            className="rounded-none"
            role="tab"
            aria-selected={mode === "sign-in"}
            onClick={() => {
              setMode("sign-in");
              setConfirmationPending(false);
            }}
          >
            Sign In
          </Button>
          <Button
            type="button"
            variant={mode === "sign-up" ? "default" : "ghost"}
            className="rounded-none"
            role="tab"
            aria-selected={mode === "sign-up"}
            onClick={() => {
              setMode("sign-up");
              setConfirmationPending(false);
            }}
          >
            Create Account
          </Button>
        </div>

        <h1 className="font-serif text-2xl text-charcoal text-center mb-2">
          {mode === "sign-in" ? "Sign In" : "Create Account"}
        </h1>

        <p className="text-sm text-stone text-center mb-8">
          {mode === "sign-in"
            ? "Access the leads dashboard"
            : "The first account created receives admin access."}
        </p>

        {confirmationPending && mode === "sign-up" && (
          <p role="status" className="mb-6 border border-border bg-linen px-4 py-3 text-sm text-charcoal">
            We sent a confirmation link to {email}. Confirm your account, then sign in.
          </p>
        )}

        <form onSubmit={handleSubmit} className="space-y-4">
          {mode === "sign-up" && (
            <div>
              <label htmlFor="display-name" className="block text-xs tracking-[0.15em] uppercase text-charcoal/70 mb-2">
                Name
              </label>
              <input
                id="display-name"
                type="text"
                required
                maxLength={80}
                autoComplete="name"
                value={displayName}
                onChange={(e) => setDisplayName(e.target.value)}
                className="w-full px-4 py-3 bg-background border border-border focus:border-primary focus:outline-none text-sm"
                placeholder="Yomi Samuel"
              />
            </div>
          )}
          <div>
            <label htmlFor="email" className="block text-xs tracking-[0.15em] uppercase text-charcoal/70 mb-2">
              Email
            </label>

            <input
              id="email"
              type="email"
              required
              autoComplete="email"
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              className="w-full px-4 py-3 bg-background border border-border focus:border-primary focus:outline-none text-sm"
              placeholder="you@example.com"
            />
          </div>

          <div>
            <label htmlFor="password" className="block text-xs tracking-[0.15em] uppercase text-charcoal/70 mb-2">
              Password
            </label>

            <input
              id="password"
              type="password"
              required
              autoComplete={mode === "sign-in" ? "current-password" : "new-password"}
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              className="w-full px-4 py-3 bg-background border border-border focus:border-primary focus:outline-none text-sm"
              placeholder="••••••••"
            />
          </div>

          <Button
            type="submit"
            disabled={loading}
            className="btn-gold w-full flex items-center justify-center gap-2"
          >
            {loading && (
              <Loader2 className="w-4 h-4 animate-spin" />
            )}

            {mode === "sign-in" ? "Sign In" : "Create Account"}
          </Button>
        </form>
      </motion.div>
    </div>
  );
}